$ErrorActionPreference = 'Stop'

# Exploratory read-only snapshot. Run in 64-bit PowerShell from the game root.
# No injection, process writes, suspension, game launch, or asset changes.
if (-not [Environment]::Is64BitProcess) { throw 'Use 64-bit PowerShell.' }
$root = (Get-Location).ProviderPath
$exe = Join-Path $root 'harmonyrecomp.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { throw "Game-root executable not found: $exe" }
$exe = (Resolve-Path -LiteralPath $exe).ProviderPath
$processes = @(Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue | Where-Object {
    try { [string]::Equals($_.Path, $exe, [StringComparison]::OrdinalIgnoreCase) } catch { $false }
})
if ($processes.Count -ne 1) { throw "Expected one accessible matching process; found $($processes.Count)." }
$process = $processes[0]
$startTime = $process.StartTime.ToString('o')
$exeHash = (Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash
$expectedRuntime = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'
try {
    $modules = @($process.Modules | Where-Object { $_.ModuleName -ieq 'rexruntime.dll' })
    if ($modules.Count -ne 1) { throw "Expected one rexruntime.dll; found $($modules.Count)." }
    $runtimePath = $modules[0].FileName
    $runtimeHash = (Get-FileHash -LiteralPath $runtimePath -Algorithm SHA256).Hash
} catch { throw "Could not verify loaded runtime file: $($_.Exception.Message)" }
if ($runtimeHash -ne $expectedRuntime) { throw 'Runtime disk fingerprint differs from the previously inspected build; no process-memory reads attempted.' }

if (-not ('HarmonyLiveMenuManagerV1' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

public static class HarmonyLiveMenuManagerV1 {
    const uint Rights = 0x0410; // PROCESS_QUERY_INFORMATION | PROCESS_VM_READ
    const uint MemCommit = 0x1000, PageGuard = 0x100;
    const ulong GuestLimit = 0x100000000UL, HeapEnd = 0x7F000000UL;
    const uint Global = 0x8291D954;
    static readonly uint[] MenuAnchor = { 0, 1, 12, 13, 8, 9, 10, 11, 2, 3, 5, 4, 6, 7, 14 };
    static readonly uint[] EquipAnchor = { 0, 1, 6, 6, 6, 6, 6, 6, 2, 3, 4, 5, 6, 6, 6 };

    [StructLayout(LayoutKind.Sequential)]
    struct MEMORY_BASIC_INFORMATION {
        public IntPtr BaseAddress;
        public IntPtr AllocationBase;
        public uint AllocationProtect;
        public ushort PartitionId;
        public UIntPtr RegionSize;
        public uint State;
        public uint Protect;
        public uint Type;
    }
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern IntPtr OpenProcess(uint access, bool inherit, int pid);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool CloseHandle(IntPtr process);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern UIntPtr VirtualQueryEx(IntPtr process, IntPtr address, out MEMORY_BASIC_INFORMATION info, UIntPtr length);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadProcessMemory(IntPtr process, IntPtr address, [Out] byte[] data, UIntPtr length, out UIntPtr read);

    static bool Readable(uint protection) {
        if ((protection & PageGuard) != 0) return false;
        uint p = protection & 0xFF;
        return p == 0x02 || p == 0x04 || p == 0x08 || p == 0x20 || p == 0x40 || p == 0x80;
    }
    static byte[] ReadHost(IntPtr process, ulong address, int length) {
        if (length < 1 || length > 64 || address > (ulong)long.MaxValue - (ulong)length)
            throw new InvalidOperationException("Invalid host read range.");
        ulong end = address + (ulong)length, cursor = address;
        while (cursor < end) {
            MEMORY_BASIC_INFORMATION mbi;
            UIntPtr size = new UIntPtr((uint)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION)));
            UIntPtr actual = VirtualQueryEx(process, new IntPtr((long)cursor), out mbi, size);
            if (actual.ToUInt64() != size.ToUInt64()) throw new InvalidOperationException("VirtualQueryEx failed at host 0x" + cursor.ToString("X"));
            ulong region = (ulong)mbi.BaseAddress.ToInt64(), span = mbi.RegionSize.ToUInt64();
            if (span == 0 || region > cursor || region > ulong.MaxValue - span || cursor >= region + span || mbi.State != MemCommit || !Readable(mbi.Protect))
                throw new InvalidOperationException("Host range not committed/readable at 0x" + cursor.ToString("X"));
            cursor = Math.Min(end, region + span);
        }
        byte[] bytes = new byte[length];
        UIntPtr read;
        if (!ReadProcessMemory(process, new IntPtr((long)address), bytes, new UIntPtr((uint)length), out read) || read.ToUInt64() != (ulong)length)
            throw new InvalidOperationException("ReadProcessMemory failed or returned a partial read at host 0x" + address.ToString("X"));
        return bytes;
    }
    static byte[] Guest(IntPtr p, ulong b, ulong guest, int size) {
        if (size < 1 || guest >= GuestLimit || (ulong)size > GuestLimit - guest || b > (ulong)long.MaxValue - guest)
            throw new InvalidOperationException("Invalid guest read range.");
        return ReadHost(p, b + guest, size);
    }
    static bool Heap(ulong guest, ulong size) {
        return guest >= 0x10000UL && guest < HeapEnd && size <= HeapEnd - guest && (guest & 3) == 0;
    }
    static uint U32(byte[] x, int i) {
        return ((uint)x[i] << 24) | ((uint)x[i + 1] << 16) | ((uint)x[i + 2] << 8) | x[i + 3];
    }
    static uint Word(IntPtr p, ulong b, ulong addr) { return U32(Guest(p, b, addr, 4), 0); }
    static bool Anchor(IntPtr p, ulong b, uint address, uint[] expected) {
        try {
            byte[] bytes = Guest(p, b, address, expected.Length * 4);
            for (int i = 0; i < expected.Length; i++) if (U32(bytes, i * 4) != expected[i]) return false;
            return true;
        } catch (InvalidOperationException) { return false; }
    }
    static string Hex(uint v) { return "0x" + v.ToString("X8"); }
    static string Capture(IntPtr p, ulong b) {
        StringBuilder s = new StringBuilder();
        uint wrapper = Word(p, b, Global);
        s.AppendLine("Guest global 0x8291D954 -> wrapper=" + Hex(wrapper));
        if (wrapper == 0) { s.AppendLine("Wrapper is null; no manager followed."); return s.ToString(); }
        if (!Heap(wrapper, 4)) throw new InvalidOperationException("Wrapper outside supported aligned normal guest heap; no manager followed.");
        uint manager = Word(p, b, wrapper);
        s.AppendLine("Wrapper +0 -> manager candidate=" + Hex(manager));
        if (manager == 0) { s.AppendLine("Manager candidate is null; no entries followed."); return s.ToString(); }
        if (!Heap(manager, 924)) throw new InvalidOperationException("Manager candidate outside supported aligned normal guest heap.");
        byte[] slots = Guest(p, b, (ulong)manager + 800, 32);
        byte[] indexes = Guest(p, b, (ulong)manager + 832, 16);
        byte[] state = Guest(p, b, (ulong)manager + 916, 8);
        s.AppendLine("Manager +832=" + U32(indexes, 0) + " +836=" + U32(indexes, 4) + " +840=" + U32(indexes, 8) + " +844=" + U32(indexes, 12));
        s.AppendLine("Manager +916..+919 bytes=" + BitConverter.ToString(state, 0, 4) + "; +920=" + U32(state, 4));
        for (int i = 0; i < 4; i++) {
            uint outer = U32(slots, i * 8);
            uint extra = U32(slots, i * 8 + 4);
            s.AppendLine("Entry " + i + ": outer=" + Hex(outer) + "; +4 raw=" + Hex(extra));
            if (outer == 0) continue;
            if (!Heap(outer, 160)) throw new InvalidOperationException("Entry " + i + " outer outside supported aligned normal guest heap.");
            uint tag = Word(p, b, (ulong)outer + 128);
            s.AppendLine("  outer +128 candidate tag=" + tag + " (" + Hex(tag) + ")");
            if (tag != 24) { s.AppendLine("  Not tagged 24; +156 not followed."); continue; }
            uint child = Word(p, b, (ulong)outer + 156);
            s.AppendLine("  outer +156 child candidate=" + Hex(child));
            if (child == 0) { s.AppendLine("  Child is null."); continue; }
            if (!Heap(child, 532)) throw new InvalidOperationException("Entry " + i + " child outside supported aligned normal guest heap.");
            uint back = Word(p, b, (ulong)child + 528);
            s.AppendLine("  child +528 back-pointer=" + Hex(back) + "; matches outer=" + (back == outer));
            if (back != outer) { s.AppendLine("  Back-pointer mismatch; candidate fields not followed."); continue; }
            byte[] data = Guest(p, b, (ulong)child + 348, 64);
            uint index = U32(data, 0);
            s.AppendLine("  child +348 raw index=" + index + " (" + Hex(index) + ")");
            s.Append("  child +352 15 raw words:");
            for (int j = 0; j < 15; j++) s.Append(' ').Append(U32(data, 4 + j * 4));
            s.AppendLine();
            if (index < 15) s.AppendLine("  word at +352[index]=" + U32(data, 4 + (int)index * 4));
            else s.AppendLine("  Index outside 0..14; no indexed interpretation.");
        }
        return s.ToString();
    }
    public static string Inspect(int pid) {
        IntPtr p = OpenProcess(Rights, false, pid);
        if (p == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error(), "OpenProcess query/read failed.");
        try {
            List<ulong> candidates = new List<ulong>();
            for (int n = 32; n <= 47; n++) {
                ulong b = 1UL << n;
                if (Anchor(p, b, 0x821D3C80, MenuAnchor) && Anchor(p, b, 0x821CA4F0, EquipAnchor)) candidates.Add(b);
            }
            if (candidates.Count != 1) throw new InvalidOperationException("Expected exactly one mapping matching both anchors; found " + candidates.Count + ". No manager reads performed.");
            ulong baseAddress = candidates[0];
            string first = Capture(p, baseAddress);
            string second = Capture(p, baseAddress);
            if (!String.Equals(first, second, StringComparison.Ordinal)) throw new InvalidOperationException("Consecutive captures differ; no snapshot reported. Keep the menu still and retry.");
            if (!Anchor(p, baseAddress, 0x821D3C80, MenuAnchor) || !Anchor(p, baseAddress, 0x821CA4F0, EquipAnchor))
                throw new InvalidOperationException("A mapping anchor changed; no snapshot reported.");
            return "Both anchor tables matched one host mapping candidate: 0x" + baseAddress.ToString("X") + "\r\n" + first +
                "Two consecutive captures agreed; this is not atomic and cannot prove object identity, lifetime, slot association or execution.\r\n";
        } finally { CloseHandle(p); }
    }
}
'@
}
Write-Host "Target PID: $($process.Id). Reading bounded candidate state; keep the screen still."
$snapshot = [HarmonyLiveMenuManagerV1]::Inspect($process.Id)
$outDir = Join-Path $root 'Research'
[void](New-Item -ItemType Directory -Path $outDir -Force)
$output = Join-Path $outDir ('live-menu-manager-' + [guid]::NewGuid().ToString('N') + '.txt')
$header = @(
    'READ-ONLY LIVE CANDIDATE MENU MANAGER SNAPSHOT'
    'No process writes, injection, suspension, launch, or changes to game files.'
    'Paths, process details and memory addresses may be sensitive.'
    "Captured UTC: $([DateTime]::UtcNow.ToString('o'))"
    "PID: $($process.Id); process start: $startTime"
    "Executable: $exe; disk SHA-256: $exeHash"
    "Loaded runtime path: $runtimePath; disk SHA-256: $runtimeHash"
    'Disk hashes do not authenticate the process memory or generated sources.'
    ''
) -join [Environment]::NewLine
$stream = [IO.File]::Open($output, [IO.FileMode]::CreateNew, [IO.FileAccess]::Write, [IO.FileShare]::Read)
try {
    $writer = [IO.StreamWriter]::new($stream, [Text.UTF8Encoding]::new($false))
    try { $writer.Write($header); $writer.Write($snapshot) } finally { $writer.Dispose() }
} finally { $stream.Dispose() }
Write-Host $snapshot
Write-Host "Report saved: $output"
Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $output -Algorithm SHA256).Hash)"
Write-Host 'Share the complete report and console output. Paths and addresses may be sensitive.'
