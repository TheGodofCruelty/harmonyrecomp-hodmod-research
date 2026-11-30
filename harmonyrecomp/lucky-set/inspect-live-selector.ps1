$ErrorActionPreference = 'Stop'

# Run from the game root while exactly one matching game process is running.
# Read-only: no game launch, injection, writes, suspension, or asset modification.
# This is an exploratory external reader, not a synchronized in-game snapshot.
if (-not [Environment]::Is64BitProcess) {
    throw 'Use a 64-bit PowerShell process.'
}

$root = (Get-Location).ProviderPath
$exe = Join-Path $root 'harmonyrecomp.exe'
if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) {
    throw "Game-root executable not found: $exe"
}
$exe = (Resolve-Path -LiteralPath $exe).ProviderPath
$expectedRuntime = '5CA30D0E9DC61F1408E381BF79E37BF8EBAE758805AD0FD52B3A2B3CEBED54AD'

$matches = @(
    Get-Process -Name 'harmonyrecomp' -ErrorAction SilentlyContinue |
        Where-Object {
            try { [string]::Equals($_.Path, $exe, [StringComparison]::OrdinalIgnoreCase) }
            catch { $false }
        }
)
if ($matches.Count -ne 1) {
    throw "Expected exactly one accessible running process for $exe; found $($matches.Count)."
}
$process = $matches[0]
Write-Host "Target PID: $($process.Id)"
Write-Host "Executable: $exe"
Write-Host "Executable file SHA-256 (disk fingerprint): $((Get-FileHash -LiteralPath $exe -Algorithm SHA256).Hash)"
Write-Host "Process start: $($process.StartTime.ToString('o'))"

# Verify the loaded module path and its on-disk file fingerprint. This is not
# a hash of the mapped DLL's in-memory bytes and cannot prove source identity.
try {
    $runtimeModules = @($process.Modules | Where-Object { $_.ModuleName -ieq 'rexruntime.dll' })
    if ($runtimeModules.Count -ne 1) { throw "Expected one rexruntime.dll module; found $($runtimeModules.Count)." }
    $runtimePath = $runtimeModules[0].FileName
    $runtimeHash = (Get-FileHash -LiteralPath $runtimePath -Algorithm SHA256).Hash
} catch {
    throw "Could not verify the loaded runtime module and its file: $($_.Exception.Message)"
}
Write-Host "Loaded runtime path: $runtimePath"
Write-Host "Loaded runtime file SHA-256 (disk fingerprint): $runtimeHash"
if ($runtimeHash -ne $expectedRuntime) {
    throw 'Loaded runtime file fingerprint differs from the previously inspected build; no process-memory reads attempted.'
}

if (-not ('HarmonyLiveSelectorV1' -as [type])) {
    Add-Type -TypeDefinition @'
using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Runtime.InteropServices;
using System.Text;

public static class HarmonyLiveSelectorV1 {
    // Only PROCESS_QUERY_INFORMATION | PROCESS_VM_READ; no write or injection rights.
    const uint Rights = 0x0410;
    const uint MEM_COMMIT = 0x1000;
    const uint PAGE_GUARD = 0x100;
    const ulong GuestLimit = 0x100000000UL;
    const ulong NormalHeapEnd = 0x7F000000UL;
    const uint RecordSize = 808;
    const int MaxRecords = 64;
    const uint Selector = 0x82933588;
    const uint CollectionGlobal = 0x8291D968;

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
    static extern IntPtr OpenProcess(uint access, bool inherit, int processId);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool CloseHandle(IntPtr handle);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern UIntPtr VirtualQueryEx(IntPtr handle, IntPtr address,
        out MEMORY_BASIC_INFORMATION info, UIntPtr length);
    [DllImport("kernel32.dll", SetLastError = true)]
    static extern bool ReadProcessMemory(IntPtr handle, IntPtr address,
        [Out] byte[] buffer, UIntPtr size, out UIntPtr bytesRead);

    static bool IsReadable(uint protection) {
        if ((protection & PAGE_GUARD) != 0) return false;
        uint p = protection & 0xFF;
        return p == 0x02 || p == 0x04 || p == 0x08 ||
               p == 0x20 || p == 0x40 || p == 0x80;
    }

    // Validate each host region covered; only bounded reads of <= 64 bytes.
    static byte[] ReadHost(IntPtr process, ulong address, int length) {
        if (length < 1 || length > 64 || address > (ulong)long.MaxValue - (ulong)length)
            throw new InvalidOperationException("Invalid host read range.");
        ulong end = address + (ulong)length;
        ulong cursor = address;
        while (cursor < end) {
            MEMORY_BASIC_INFORMATION mbi;
            UIntPtr returned = VirtualQueryEx(process, new IntPtr((long)cursor), out mbi,
                new UIntPtr((uint)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION))));
            if (returned.ToUInt64() != (ulong)Marshal.SizeOf(typeof(MEMORY_BASIC_INFORMATION)))
                throw new InvalidOperationException("VirtualQueryEx failed for host address 0x" + cursor.ToString("X") + ".");
            ulong region = (ulong)mbi.BaseAddress.ToInt64();
            ulong size = mbi.RegionSize.ToUInt64();
            if (size == 0 || region > cursor || region > ulong.MaxValue - size ||
                cursor >= region + size || mbi.State != MEM_COMMIT || !IsReadable(mbi.Protect))
                throw new InvalidOperationException("Host range is not committed and readable at 0x" + cursor.ToString("X") + ".");
            cursor = Math.Min(end, region + size);
        }
        byte[] data = new byte[length];
        UIntPtr read;
        if (!ReadProcessMemory(process, new IntPtr((long)address), data,
            new UIntPtr((uint)length), out read) || read.ToUInt64() != (ulong)length)
            throw new InvalidOperationException("ReadProcessMemory failed or returned a partial read at 0x" + address.ToString("X") + ".");
        return data;
    }

    static byte[] ReadGuest(IntPtr p, ulong baseAddress, ulong guest, int length) {
        if (length < 1 || guest >= GuestLimit || (ulong)length > GuestLimit - guest ||
            baseAddress > (ulong)long.MaxValue - guest)
            throw new InvalidOperationException("Invalid guest range.");
        return ReadHost(p, baseAddress + guest, length);
    }
    static uint BE32(byte[] data, int i) {
        return ((uint)data[i] << 24) | ((uint)data[i + 1] << 16) |
               ((uint)data[i + 2] << 8) | data[i + 3];
    }
    static uint Word(IntPtr p, ulong b, ulong guest) {
        return BE32(ReadGuest(p, b, guest, 4), 0);
    }
    static bool Anchor(IntPtr p, ulong b, uint guest, uint[] expected) {
        try {
            byte[] data = ReadGuest(p, b, guest, expected.Length * 4);
            for (int i = 0; i < expected.Length; i++)
                if (BE32(data, i * 4) != expected[i]) return false;
            return true;
        } catch (InvalidOperationException) { return false; }
    }
    static bool InNormalHeap(ulong guest, ulong size) {
        return guest >= 0x10000UL && guest < NormalHeapEnd && size <= NormalHeapEnd - guest;
    }
    static bool Same(byte[] a, byte[] b) {
        if (a.Length != b.Length) return false;
        for (int i = 0; i < a.Length; i++) if (a[i] != b[i]) return false;
        return true;
    }
    sealed class Snapshot {
        public byte[] SelectorBytes;
        public byte Key17120;
        public uint Collection;
        public uint Start;
        public uint End;
        public uint[] Keys;
        public byte[][] Flags;
    }
    static Snapshot Capture(IntPtr p, ulong b) {
        Snapshot s = new Snapshot();
        s.SelectorBytes = ReadGuest(p, b, (ulong)Selector + 4032, 3);
        s.Key17120 = ReadGuest(p, b, (ulong)Selector + 17120, 1)[0];
        s.Collection = Word(p, b, CollectionGlobal);
        if (s.Collection == 0) throw new InvalidOperationException("Collection global is null; try after entering the character or equipment screen.");
        if (!InNormalHeap(s.Collection, 12)) throw new InvalidOperationException("Collection object is outside the supported normal guest heap range.");
        byte[] header = ReadGuest(p, b, s.Collection, 12);
        s.Start = BE32(header, 4);
        s.End = BE32(header, 8);
        if (s.Start == 0 && s.End == 0) throw new InvalidOperationException("Record collection is empty.");
        if (s.End < s.Start) throw new InvalidOperationException("Record end precedes start; snapshot may be changing.");
        ulong span = (ulong)s.End - s.Start;
        if (span == 0) throw new InvalidOperationException("Record collection is empty.");
        if (span % RecordSize != 0 || span / RecordSize > MaxRecords || !InNormalHeap(s.Start, span))
            throw new InvalidOperationException("Record span is invalid, outside the supported heap, or exceeds the 64-record cap.");
        int count = (int)(span / RecordSize);
        s.Keys = new uint[count];
        s.Flags = new byte[count][];
        for (int i = 0; i < count; i++) {
            ulong record = (ulong)s.Start + (ulong)i * RecordSize;
            s.Keys[i] = Word(p, b, record);
            s.Flags[i] = ReadGuest(p, b, record + 712, 15);
        }
        return s;
    }
    static bool EqualSnapshot(Snapshot a, Snapshot b) {
        if (!Same(a.SelectorBytes, b.SelectorBytes) || a.Key17120 != b.Key17120 ||
            a.Collection != b.Collection || a.Start != b.Start || a.End != b.End ||
            a.Keys.Length != b.Keys.Length) return false;
        for (int i = 0; i < a.Keys.Length; i++)
            if (a.Keys[i] != b.Keys[i] || !Same(a.Flags[i], b.Flags[i])) return false;
        return true;
    }
    public static string Inspect(int pid) {
        IntPtr p = OpenProcess(Rights, false, pid);
        if (p == IntPtr.Zero) throw new Win32Exception(Marshal.GetLastWin32Error(), "OpenProcess with query/read rights failed.");
        try {
            // Candidate search is specific to the inspected Rex implementation:
            // it tried mapping bases 2^32 through 2^63. Restrict to Windows user
            // candidates 2^32..2^47 and require BOTH reduced-probe anchors.
            uint[] menu = { 0, 1, 12, 13, 8, 9, 10, 11, 2, 3, 5, 4, 6, 7, 14 };
            uint[] equip = { 0, 1, 6, 6, 6, 6, 6, 6, 2, 3, 4, 5, 6, 6, 6 };
            List<ulong> candidates = new List<ulong>();
            for (int n = 32; n <= 47; n++) {
                ulong b = 1UL << n;
                if (Anchor(p, b, 0x821D3C80, menu) && Anchor(p, b, 0x821CA4F0, equip))
                    candidates.Add(b);
            }
            if (candidates.Count != 1)
                throw new InvalidOperationException("Expected one mapping candidate matching both anchors; found " + candidates.Count + ". No selector/record reads performed.");
            ulong mappedBase = candidates[0];
            Snapshot first = Capture(p, mappedBase);
            Snapshot second = Capture(p, mappedBase);
            if (!EqualSnapshot(first, second))
                throw new InvalidOperationException("Snapshots differ; no record results reported. Keep the screen still and retry.");
            if (!Anchor(p, mappedBase, 0x821D3C80, menu) || !Anchor(p, mappedBase, 0x821CA4F0, equip))
                throw new InvalidOperationException("An anchor changed during the read; no record results reported.");
            StringBuilder output = new StringBuilder();
            output.AppendLine("Both 15-word anchor tables matched at one candidate host mapping base: 0x" + mappedBase.ToString("X"));
            output.AppendLine("Selector guest 0x82933588: +4032 index=" + first.SelectorBytes[0] +
                ", +4033 key byte=" + first.SelectorBytes[1] + ", +4034=" + first.SelectorBytes[2] +
                ", +17120 key byte=" + first.Key17120);
            output.AppendLine("Collection guest pointer=0x" + first.Collection.ToString("X8") +
                ", start=0x" + first.Start.ToString("X8") + ", end(exclusive)=0x" + first.End.ToString("X8") +
                ", count=" + first.Keys.Length);
            output.AppendLine("Record index | +0 key (u32) | +712..+726 raw bytes");
            for (int i = 0; i < first.Keys.Length; i++) {
                output.Append(i == first.SelectorBytes[0] ? "> " : "  ");
                output.Append(i).Append(" | ").Append(first.Keys[i]).Append(" (0x")
                    .Append(first.Keys[i].ToString("X8")).Append(") | ");
                for (int j = 0; j < first.Flags[i].Length; j++) {
                    if (j != 0) output.Append(' ');
                    output.Append(first.Flags[i][j].ToString("X2"));
                }
                output.AppendLine();
            }
            if (first.SelectorBytes[0] >= first.Keys.Length)
                output.AppendLine("WARNING: selector index is outside the captured collection.");
            output.AppendLine("Two consecutive snapshots agreed. This is not an atomic snapshot or proof of loaded asset provenance.");
            output.AppendLine("The > marker is the reported selector index, not independent proof of character identity.");
            return output.ToString();
        } finally { CloseHandle(p); }
    }
}
'@
}

# The game may change while this runs. No retries, suspension, or writes.
Write-Host "`nReading bounded live-state candidates..."
Write-Host ([HarmonyLiveSelectorV1]::Inspect($process.Id))
