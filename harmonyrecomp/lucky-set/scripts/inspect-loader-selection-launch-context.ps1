$ErrorActionPreference = 'Stop'

$loc = Get-Location
if ($loc.Provider.Name -ne 'FileSystem' -or
    (Split-Path -Leaf $loc.ProviderPath) -cne 'Research') {
    throw 'Run this from the existing Research folder.'
}

$research = $loc.ProviderPath
$root = Split-Path -Parent $research
$backend = Join-Path $root 'HoD Editor\HoD Editor Files\tools\hodtools.exe'
$report = Join-Path $research (
    'loader-selection-launch-context-' +
    [guid]::NewGuid().ToString('N') + '.txt'
)

$expected = '2BCE4ACA5A15CC7AEF432CFED73C69476BFC2792DF1FF21A0A1CBE47064F0764'
$lines = New-Object 'System.Collections.Generic.List[string]'

function Add-Line([string]$text) {
    $lines.Add($text)
}

function Get-StreamSha256([IO.Stream]$stream) {
    $stream.Position = 0
    $sha = [Security.Cryptography.SHA256]::Create()
    try {
        return ([BitConverter]::ToString($sha.ComputeHash($stream)) -replace '-', '')
    } finally {
        $sha.Dispose()
    }
}

$stream = $null
$before = $null
$success = $false

try {
    Add-Line 'READ-ONLY STATIC LOADER SELECTION AND GAME-PROCESS LEADS.'
    Add-Line 'hodtools.exe is read as data; no game, tools, package or DLL is executed.'
    Add-Line 'Package contents, loader state and save contents are not intentionally opened.'
    Add-Line 'ASCII runs are static clues, not reconstructed source or proof of control flow.'
    Add-Line 'Offsets are disk file offsets, not runtime addresses. Strings may be unrelated.'
    Add-Line 'Hashes are snapshots and do not establish package selection or session identity.'
    Add-Line 'Review paths and executable strings before sharing this report.'
    Add-Line ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
    Add-Line ('Research: ' + $research)
    Add-Line ('Backend: ' + $backend)

    $running = @(
        Get-Process -Name 'harmonyrecomp', 'hodtools', 'HoD Tools', 'HoDToolsHost' `
            -ErrorAction SilentlyContinue
    )
    if ($running.Count -gt 0) {
        foreach ($p in $running) {
            Add-Line ('Selected process observed: {0} PID {1}' -f $p.ProcessName, $p.Id)
        }
        throw 'Close the game and HoD Tools before this inspection.'
    }
    Add-Line 'No selected process names observed; this is not a comprehensive process check.'

    $item = Get-Item -LiteralPath $backend -Force -ErrorAction Stop
    if ($item.PSIsContainer -or
        (($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0)) {
        throw 'Backend is not a regular non-reparse file.'
    }

    $stream = [IO.File]::Open(
        $backend,
        [IO.FileMode]::Open,
        [IO.FileAccess]::Read,
        [IO.FileShare]::Read
    )

    Add-Line ('Opened backend bytes: ' + $stream.Length)
    $before = Get-StreamSha256 $stream
    Add-Line ('Backend SHA-256 before: ' + $before)

    if ($before -cne $expected) {
        throw 'Backend hash differs from the earlier report; historical offsets not inspected.'
    }

    $targets = @(
        [pscustomobject]@{
            Label  = 'Package scan continuation beyond earlier output cap'
            Offset = [long]0x4047812
            Anchor = 'ascan'
            Before = 256
            After  = 6144
        }
        [pscustomobject]@{
            Label  = 'Configured game and loader-data clue'
            Offset = [long]0x401332F
            Anchor = 'loader_data'
            Before = 1024
            After  = 3072
        }
        [pscustomobject]@{
            Label  = 'Game process identification clue'
            Offset = [long]0x3E2E917
            Anchor = 'harmonyrecomp.exe'
            Before = 1024
            After  = 3072
        }
    )

    foreach ($target in $targets) {
        $start = [Math]::Max([long]0, $target.Offset - $target.Before)
        $end = [Math]::Min([long]$stream.Length, $target.Offset + $target.After)
        $length = [int]($end - $start)

        if ($length -le 0 -or
            ($target.Offset + $target.Anchor.Length) -gt $end) {
            throw ('Anchor outside available bytes: ' + $target.Label)
        }

        $bytes = New-Object byte[] $length
        $stream.Position = $start
        $read = 0

        while ($read -lt $length) {
            $n = $stream.Read($bytes, $read, $length - $read)
            if ($n -le 0) {
                throw ('Short read: ' + $target.Label)
            }
            $read += $n
        }

        $text = [Text.Encoding]::GetEncoding(28591).GetString($bytes)
        $relative = [int]($target.Offset - $start)

        if ($text.Substring($relative, $target.Anchor.Length) -cne $target.Anchor) {
            throw ('Anchor mismatch: ' + $target.Label)
        }

        Add-Line (
            '--- {0}; anchor=0x{1:X}; window=[0x{2:X},0x{3:X}); bytes={4} ---' -f
            $target.Label, $target.Offset, $start, $end, $length
        )

        $runs = [regex]::Matches($text, '[\x20-\x7E]{4,}')
        $truncated = 0

        foreach ($run in $runs) {
            $value = $run.Value
            if ($value.Length -gt 1024) {
                $value = $value.Substring(0, 1024) + ' [run truncated]'
                $truncated++
            }
            Add-Line ('  0x{0:X}: {1}' -f ($start + $run.Index), $value)
        }

        Add-Line (
            'Runs listed: {0}; truncated runs: {1}; window boundaries may split runs.' -f
            $runs.Count, $truncated
        )
    }

    $success = $true
} catch {
    Add-Line ('INCOMPLETE: ' + $_.Exception.Message)
} finally {
    if ($stream) {
        try {
            $after = Get-StreamSha256 $stream
            Add-Line ('Backend SHA-256 after: ' + $after)
            if ($before -and $after -cne $before) {
                Add-Line 'WARNING: backend hash changed; findings are unreliable.'
                $success = $false
            }
        } catch {
            Add-Line ('After-hash failed: ' + $_.Exception.Message)
            $success = $false
        }
        $stream.Dispose()
    }
}

if ($success) {
    Add-Line 'WINDOW INSPECTION COMPLETE: selection, launch binding and authorization remain unknown.'
} else {
    Add-Line 'WINDOW INSPECTION INCOMPLETE: see error above.'
}

try {
    $out = [IO.File]::Open(
        $report,
        [IO.FileMode]::CreateNew,
        [IO.FileAccess]::Write,
        [IO.FileShare]::Read
    )
    try {
        $writer = New-Object IO.StreamWriter(
            $out,
            (New-Object Text.UTF8Encoding($false))
        )
        try {
            foreach ($line in $lines) {
                $writer.WriteLine($line)
            }
        } finally {
            $writer.Dispose()
        }
    } finally {
        $out.Dispose()
    }

    Write-Host "Report: $report"
    if (-not $success) {
        Write-Host 'Inspection incomplete; please send the report.'
    }
} catch {
    Write-Host ('Could not save report: ' + $_.Exception.Message)
}
