# READ-ONLY PROCESS SNAPSHOT. Run from the HarmonyRecomp game root.
# Does not launch a process, inject code, load target DLLs, or change game files.
# Writes one uniquely named report directly under .\Research\.
# Inspect only after starting the game normally through the loader; if it is not
# running, this script reports that fact rather than launching it.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
New-Item -ItemType Directory -Path $research -Force | Out-Null
$report = Join-Path $research ('loader-dxgi-process-snapshot-' + [guid]::NewGuid().ToString('N') + '.txt')
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string] $text) { $lines.Add($text); Write-Host $text }
function Disk-Info([string] $path, [string] $label) {
    if ([string]::IsNullOrWhiteSpace($path)) {
        Note "  ${label}: path unavailable; disk hash not checked."
        return
    }
    Note "  ${label} path: $path"
    try {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf -ErrorAction Stop)) {
            Note '  Disk file not found or not a regular file; no hash.'
            return
        }
        $item = Get-Item -LiteralPath $path -Force -ErrorAction Stop
        Note "  Disk size: $($item.Length) bytes; attributes: $($item.Attributes)"
        $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256 -ErrorAction Stop).Hash
        Note "  Disk SHA-256 at snapshot: $hash"
    } catch {
        Note ('  Disk inspection unavailable: ' + $_.Exception.Message)
    }
}
try {
    Note 'READ-ONLY LOADER/GAME PROCESS AND MODULE SNAPSHOT.'
    Note 'No process is launched; no target DLL is loaded or injected by this script.'
    Note 'Results are point-in-time observations, not a launch trace or proof of who loaded a DLL.'
    Note 'File hashes are of current disk files, not verified in-memory module bytes.'
    Note 'Only selected process and module names are inspected; missing or inaccessible entries are not proof of absence.'
    Note 'No command lines or environment variables are intentionally recorded.'
    Note "UTC: $([DateTime]::UtcNow.ToString('o'))"
    Note "Current directory: $root"
    Note "64-bit Windows: $([Environment]::Is64BitOperatingSystem); 64-bit PowerShell: $([Environment]::Is64BitProcess)"
    if (-not [Environment]::Is64BitOperatingSystem -or -not [Environment]::Is64BitProcess) {
        throw 'This snapshot requires 64-bit Windows and 64-bit PowerShell.'
    }
    Note "`n=== Selected game-root files ==="
    Disk-Info (Join-Path $root 'harmonyrecomp.exe') 'Game executable'
    Disk-Info (Join-Path $root 'dxgi.dll') 'Game-root proxy candidate'
    Disk-Info (Join-Path $root 'dxgi.chain.dll') 'Game-root chain candidate'

    Note "`n=== Selected process snapshot ==="
    Note 'CIM process list and module lists are gathered at different times; processes can exit or change.'
    try {
        $all = @(Get-CimInstance -Query 'SELECT ProcessId, ParentProcessId, Name, ExecutablePath FROM Win32_Process' -ErrorAction Stop)
    } catch {
        throw ('Could not enumerate process metadata; process audit incomplete: ' + $_.Exception.Message)
    }
    $names = @('harmonyrecomp.exe', 'HoD Tools.exe', 'HoDToolsHost.exe', 'hodtools.exe')
    $selected = @($all | Where-Object { $names -icontains $_.Name } | Sort-Object Name, ProcessId)
    $games = @($selected | Where-Object { $_.Name -ieq 'harmonyrecomp.exe' })
    Note "Matching selected process count: $($selected.Count); harmonyrecomp.exe count: $($games.Count)"
    if ($games.Count -eq 0) {
        Note 'No process named harmonyrecomp.exe was visible in this snapshot; no game module list was inspected.'
    }
    if ($selected.Count -eq 0) {
        Note 'No selected loader or game process names were visible. Other loader process names are not searched.'
    }
    foreach ($entry in $selected) {
        Note "`n--- $($entry.Name); PID $($entry.ProcessId) ---"
        Note "Reported process executable path: $($entry.ExecutablePath)"
        Note "Reported parent PID: $($entry.ParentProcessId)"
        $parent = @($all | Where-Object { $_.ProcessId -eq $entry.ParentProcessId })
        if ($parent.Count -eq 1) {
            Note "Parent in CIM snapshot: $($parent[0].Name); path: $($parent[0].ExecutablePath)"
        } else {
            Note 'Parent metadata unavailable in this snapshot; it may have exited or be inaccessible.'
        }
        Note 'Parent PID is a snapshot hint only; PID reuse and an exited launcher can make attribution unreliable.'
        Disk-Info ([string]$entry.ExecutablePath) 'Process executable on disk'
        try {
            $proc = Get-Process -Id $entry.ProcessId -ErrorAction Stop
            try { Note "Process start time (local): $($proc.StartTime.ToString('o'))" }
            catch { Note ('Process start time unavailable: ' + $_.Exception.Message) }
            $modules = @($proc.Modules)
            Note "Module enumeration succeeded; entries: $($modules.Count)"
            $wanted = @('dxgi.dll', 'dxgi.chain.dll', 'rexruntime.dll', 'd3d11.dll', 'd3d12.dll', 'vulkan-1.dll')
            $matches = @($modules | Where-Object { $wanted -icontains $_.ModuleName })
            Note "Selected-name module entries: $($matches.Count)"
            if ($matches.Count -eq 0) {
                Note 'None of the selected module names appeared in this enumeration; dynamic and earlier loads are not covered.'
            }
            foreach ($module in $matches) {
                Note "  Loaded module name: $($module.ModuleName)"
                try { Disk-Info ([string]$module.FileName) 'Loaded module path / current disk file' }
                catch { Note ('  Module path unavailable: ' + $_.Exception.Message) }
            }
        } catch {
            Note ('MODULE ENUMERATION INCOMPLETE or process exited: ' + $_.Exception.Message)
            Note 'Do not infer that a module was absent from this process.'
        }
    }
    Note "`nSNAPSHOT FINISHED. Review access errors, timing and individual process/module results."
    Note 'This does not trace DXGI exports, calls, loader initialization, mod activation, or all process names.'
} catch {
    Note ('SNAPSHOT INCOMPLETE: ' + $_.Exception.Message)
} finally {
    try {
        [IO.File]::WriteAllText($report, (($lines -join "`r`n") + "`r`n"), [Text.UTF8Encoding]::new($false))
        Write-Host "`nReport: $report"
    } catch { Write-Host ('Could not write report: ' + $_.Exception.Message) }
}
