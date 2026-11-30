# V2: process handle and exit-code capture revised; not yet validated in Windows.
# Separate test run. Executes a copy of the reported experimental DLL in a child PowerShell process.
# It does not run the game or install anything. Research is not an OS security sandbox.
$ErrorActionPreference = 'Stop'
$location = Get-Location
if ($location.Provider.Name -ne 'FileSystem' -or (Split-Path -Leaf $location.ProviderPath) -cne 'Research') {
    throw 'Run this script from the existing Research folder.'
}
if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
    throw 'This control requires 64-bit Windows and 64-bit PowerShell.'
}
$research = $location.ProviderPath
$build = Join-Path $research 'companion-state-component-build-a488dcf715c8420e84946685ae296dda'
$original = Join-Path $build 'harmony-companion-state.dll'
$expected = '4B86E4A807478EA7D03457E7A2001BD73D5FBB074E5758A8FB5BD1947917B845'
$work = Join-Path $research ('companion-state-component-run-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work -ErrorAction Stop | Out-Null
$report = Join-Path $work 'run-report.txt'
$copied = Join-Path $work 'harmony-companion-state.dll'
$worker = Join-Path $work 'worker.ps1'
$stdout = Join-Path $work 'worker.stdout.txt'
$stderr = Join-Path $work 'worker.stderr.txt'
$lines = New-Object 'System.Collections.Generic.List[string]'
$passed = $false
$checkedOriginal = $false
$copiedValid = $false
function Note([string]$text) { $lines.Add($text); Write-Host $text }
function Hash-File([string]$path) { (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash }
try {
    Note 'V2: retained process handle and asynchronous child output capture.'
    Note 'WINDOWS SYNTHETIC COMPONENT TEST: executes a copy of the reported native DLL in a separate PowerShell process.'
    Note 'No game, loader state, installed packages, proxy, chain or saves are intentionally read or modified.'
    Note 'DLL loading executes native code with current-user permissions; a child process and Research folder are not a security sandbox.'
    Note 'Hash checks are snapshots, not atomic verification or proof of binary provenance. No independent PE inspection is performed.'
    Note 'Synthetic test input is not live loader state. Authorization must always deny; this is not a plugin or game integration test.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Research: $research"
    Note "Run directory: $work"
    if ($PSCommandPath) { Note "Runner SHA-256: $(Hash-File $PSCommandPath)" }
    if (-not (Test-Path -LiteralPath $original -PathType Leaf)) { throw "Built DLL not found: $original" }
    $before = Hash-File $original
    Note "Original DLL: $original"
    Note "Original DLL SHA-256 before: $before"
    if ($before -cne $expected) { throw 'Original DLL hash differs from the reported build; no DLL was run.' }
    $checkedOriginal = $true
    Copy-Item -LiteralPath $original -Destination $copied -ErrorAction Stop
    $copyBefore = Hash-File $copied
    Note "Copied DLL SHA-256 before: $copyBefore"
    if ($copyBefore -cne $expected) { throw 'Copied DLL hash differs; no DLL was run.' }
    $copiedValid = $true
    $workerSource = @'
param([Parameter(Mandatory=$true)][string]$DllPath)
$ErrorActionPreference = 'Stop'
try {
    if (-not [Environment]::Is64BitProcess) { throw 'Child PowerShell is not 64-bit.' }
    $expected = '4B86E4A807478EA7D03457E7A2001BD73D5FBB074E5758A8FB5BD1947917B845'
    $h = (Get-FileHash -LiteralPath $DllPath -Algorithm SHA256 -ErrorAction Stop).Hash
    [Console]::WriteLine('Child DLL SHA-256 immediately before load: ' + $h)
    if ($h -cne $expected) { throw 'Child DLL hash mismatch; not loading.' }
    $code = @"
using System;
using System.Runtime.InteropServices;
using System.Text;
public static class CompanionStateControl {
    [DllImport("kernel32.dll", CharSet=CharSet.Unicode, ExactSpelling=true, SetLastError=true)]
    static extern IntPtr LoadLibraryExW(string path, IntPtr file, uint flags);
    [DllImport("kernel32.dll", CharSet=CharSet.Ansi, ExactSpelling=true, SetLastError=true)]
    static extern IntPtr GetProcAddress(IntPtr module, string name);
    [DllImport("kernel32.dll", SetLastError=true)]
    static extern bool FreeLibrary(IntPtr module);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate uint Version();
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate uint Observe(IntPtr data, uint length, IntPtr id, uint idLength);
    [UnmanagedFunctionPointer(CallingConvention.Cdecl)] delegate uint Authorize(uint observed, uint consent);
    static int checks, failures;
    static void Check(string name, uint actual, uint expected) {
        ++checks;
        if (actual == expected) Console.WriteLine("PASS " + name + " : " + actual);
        else { ++failures; Console.WriteLine("FAIL " + name + " : expected=" + expected + "; actual=" + actual); }
    }
    static T Entry<T>(IntPtr m, string name) where T : class {
        IntPtr p = GetProcAddress(m, name);
        if (p == IntPtr.Zero) throw new InvalidOperationException("Missing export " + name + "; Win32=" + Marshal.GetLastWin32Error());
        return (T)(object)Marshal.GetDelegateForFunctionPointer(p, typeof(T));
    }
    static uint Call(Observe observe, byte[] json, string id) {
        byte[] idBytes = Encoding.ASCII.GetBytes(id);
        IntPtr a = Marshal.AllocHGlobal(Math.Max(1, json.Length));
        IntPtr b = Marshal.AllocHGlobal(Math.Max(1, idBytes.Length));
        try {
            if (json.Length != 0) Marshal.Copy(json, 0, a, json.Length);
            if (idBytes.Length != 0) Marshal.Copy(idBytes, 0, b, idBytes.Length);
            return observe(a, (uint)json.Length, b, (uint)idBytes.Length);
        } finally { Marshal.FreeHGlobal(b); Marshal.FreeHGlobal(a); }
    }
    static void Case(Observe observe, string name, string json, string id, uint expected) {
        Check(name, Call(observe, Encoding.UTF8.GetBytes(json), id), expected);
    }
    public static int Run(string path) {
        IntPtr m = LoadLibraryExW(path, IntPtr.Zero, 0x00000100u | 0x00000800u);
        if (m == IntPtr.Zero) throw new InvalidOperationException("LoadLibraryExW failed; Win32=" + Marshal.GetLastWin32Error());
        try {
            Version version = Entry<Version>(m, "HarmonyCompanion_ABIVersion");
            Observe observe = Entry<Observe>(m, "HarmonyCompanion_ObserveState");
            Authorize authorize = Entry<Authorize>(m, "HarmonyCompanion_Authorize");
            Check("ABI version", version(), 1);
            Case(observe, "enabled", "{\"sample\":{\"enabled\":true,\"order\":0}}", "sample", 2);
            Case(observe, "disabled", "{\"sample\":{\"order\":0,\"enabled\":false}}", "sample", 3);
            Case(observe, "missing id", "{\"other\":{\"enabled\":true}}", "sample", 1);
            Case(observe, "missing enabled", "{\"sample\":{\"order\":0}}", "sample", 4);
            Case(observe, "string enabled", "{\"sample\":{\"enabled\":\"true\"}}", "sample", 4);
            Case(observe, "null enabled", "{\"sample\":{\"enabled\":null}}", "sample", 4);
            Case(observe, "non-object record", "{\"sample\":true}", "sample", 4);
            Case(observe, "unrelated nested key", "{\"other\":{\"enabled\":true},\"sample\":{\"enabled\":false}}", "sample", 3);
            Case(observe, "duplicate id", "{\"sample\":{},\"sample\":{}}", "sample", 0);
            Case(observe, "case-colliding keys", "{\"sample\":{\"enabled\":true,\"Enabled\":false}}", "sample", 0);
            Case(observe, "malformed json", "{\"sample\":{\"enabled\":true}", "sample", 0);
            Case(observe, "trailing content", "{}x", "sample", 0);
            Case(observe, "top level array", "[]", "sample", 0);
            Case(observe, "leading-zero number", "{\"sample\":{\"order\":01}}", "sample", 0);
            Case(observe, "escaped property refused", "{\"sam\\u0070le\":{}}", "sample", 0);
            Case(observe, "non-ascii refused", "{\"sample\":{\"note\":\"\u00e9\"}}", "sample", 0);
            Case(observe, "valid value escape", "{\"sample\":{\"note\":\"a\\nb\",\"enabled\":true}}", "sample", 2);
            Case(observe, "case-sensitive id", "{\"Sample\":{\"enabled\":true}}", "sample", 1);
            Case(observe, "invalid requested id", "{}", "BAD_ID", 0);
            Case(observe, "empty requested id", "{}", "", 0);
            Case(observe, "empty input", "", "sample", 0);
            Case(observe, "oversized input", new string(' ', 65537), "sample", 0);
            Case(observe, "excess nesting", "{\"sample\":{\"x\":[[[[[[[[[0]]]]]]]]]}}", "sample", 0);
            StringBuilder keys = new StringBuilder("{");
            for (int i = 0; i < 63; ++i) keys.Append("\"k").Append(i).Append("\":0,");
            keys.Append("\"sample\":{\"enabled\":true}}");
            Case(observe, "64 object keys", keys.ToString(), "sample", 2);
            keys = new StringBuilder("{");
            for (int i = 0; i < 64; ++i) keys.Append("\"k").Append(i).Append("\":0,");
            keys.Append("\"sample\":{\"enabled\":true}}");
            Case(observe, "65 object keys refused", keys.ToString(), "sample", 0);
            Check("null pointers", observe(IntPtr.Zero, 1, IntPtr.Zero, 1), 0);
            uint[] observations = { 0u, 1u, 2u, 3u, 4u, 0xffffffffu };
            uint[] consents = { 0u, 1u, 2u, 0xffffffffu };
            foreach (uint o in observations) foreach (uint c in consents)
                Check("deny observation=" + o + " consent=" + c, authorize(o, c), 0);
            Console.WriteLine("RESULT checks=" + checks + " failures=" + failures);
            return failures == 0 ? 0 : 1;
        } finally {
            if (!FreeLibrary(m)) throw new InvalidOperationException("FreeLibrary failed; Win32=" + Marshal.GetLastWin32Error());
        }
    }
}
"@
    Add-Type -TypeDefinition $code -Language CSharp -ErrorAction Stop
    $result = [CompanionStateControl]::Run($DllPath)
    exit $result
} catch {
    [Console]::Error.WriteLine('WORKER ERROR: ' + $_.Exception.ToString())
    exit 2
}
'@
    [IO.File]::WriteAllText($worker, $workerSource, [Text.UTF8Encoding]::new($false))
    $psExe = (Get-Process -Id $PID -ErrorAction Stop).Path
    if (-not $psExe -or -not (Test-Path -LiteralPath $psExe -PathType Leaf)) { throw 'Cannot resolve current PowerShell executable.' }
    Note "Child PowerShell: $psExe"
    Note 'Starting child once with a 90-second timeout; the copied DLL will be loaded and called.'
    # Retain the process object and native handle from creation until exit status is read.
    # Drain both redirected pipes asynchronously to avoid child-output deadlock.
    $psi = New-Object System.Diagnostics.ProcessStartInfo
    $psi.FileName = $psExe
    $psi.Arguments = '-NoProfile -NonInteractive -ExecutionPolicy Bypass -File "' + $worker + '" "' + $copied + '"'
    $psi.WorkingDirectory = $work
    $psi.UseShellExecute = $false
    $psi.CreateNoWindow = $true
    $psi.RedirectStandardOutput = $true
    $psi.RedirectStandardError = $true
    $proc = New-Object System.Diagnostics.Process
    $proc.StartInfo = $psi
    $started = $false
    $exitCode = $null
    try {
        if (-not $proc.Start()) { throw 'Unable to start child PowerShell.' }
        $started = $true
        $childHandle = $proc.Handle
        if ($childHandle -eq [IntPtr]::Zero) { throw 'Unable to retain child process handle.' }
        $outTask = $proc.StandardOutput.ReadToEndAsync()
        $errTask = $proc.StandardError.ReadToEndAsync()
        $timedOut = -not $proc.WaitForExit(90000)
        if ($timedOut) {
            Note 'Child timed out; requesting termination.'
            try { $proc.Kill() } catch { Note ('Child termination request failed: ' + $_.Exception.Message) }
            if (-not $proc.WaitForExit(5000)) { throw 'Child did not exit within 5 seconds after timeout; exit status unavailable.' }
        }
        if (-not $outTask.Wait(5000) -or -not $errTask.Wait(5000)) {
            throw 'Child output pipes did not close within 5 seconds; result incomplete.'
        }
        $outText = $outTask.Result
        $errText = $errTask.Result
        [IO.File]::WriteAllText($stdout, $outText, [Text.UTF8Encoding]::new($false))
        [IO.File]::WriteAllText($stderr, $errText, [Text.UTF8Encoding]::new($false))
        $exitCode = $proc.ExitCode
        if ($null -eq $exitCode) { throw 'Child exit code unavailable; result incomplete.' }
        Note "Child exit code: $exitCode"
    } finally {
        if ($started) {
            try {
                if (-not $proc.HasExited) {
                    Note 'Child still running during cleanup; requesting termination.'
                    $proc.Kill()
                    if (-not $proc.WaitForExit(5000)) { Note 'Child did not exit within cleanup timeout.' }
                }
            } catch { Note ('Child cleanup error: ' + $_.Exception.Message) }
        }
        $proc.Dispose()
    }
    Note '--- worker stdout ---'
    Note $outText
    Note '--- worker stderr ---'
    Note $errText
    if ($timedOut -or $null -eq $exitCode -or $exitCode -ne 0 -or $outText -notmatch '(?m)^RESULT checks=51 failures=0\s*$') {
        throw 'Windows control failed, timed out, or did not report all 51 expected checks.'
    }
    $passed = $true
} catch {
    Note ('CONTROL FAILED: ' + $_.Exception.Message)
} finally {
    if ($checkedOriginal) {
        try {
            $after = Hash-File $original
            Note "Original DLL SHA-256 after: $after"
            if ($after -cne $expected) { $passed = $false; Note 'Original DLL after-hash mismatch.' }
        } catch { $passed = $false; Note ('Original after-check failed: ' + $_.Exception.Message) }
    }
    if ($copiedValid) {
        try {
            $copyAfter = Hash-File $copied
            Note "Copied DLL SHA-256 after: $copyAfter"
            if ($copyAfter -cne $expected) { $passed = $false; Note 'Copied DLL after-hash mismatch.' }
        } catch { $passed = $false; Note ('Copy after-check failed: ' + $_.Exception.Message) }
    }
    if ($passed) { Note 'WINDOWS CONTROL PASSED: synthetic inputs only; no loader authority or game integration established.' }
    else { Note 'WINDOWS CONTROL NOT PASSED: inspect errors and worker output.' }
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message); $passed = $false }
}
if (-not $passed) { exit 1 }
