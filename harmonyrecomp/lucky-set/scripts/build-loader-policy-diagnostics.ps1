# Build-only loader policy diagnostics. Never enable these packages.
# Run from the game root in Windows PowerShell 5.1 or newer.
$ErrorActionPreference = 'Stop'
Set-StrictMode -Version 2.0

Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][System.IO.Directory]::CreateDirectory($research)
$run = [Guid]::NewGuid().ToString('N')
$work = Join-Path $research ('loader-policy-diagnostics-' + $run)
if (Test-Path -LiteralPath $work) { throw "Unexpected existing work directory: $work" }
[void][System.IO.Directory]::CreateDirectory($work)
$report = Join-Path $research ('loader-policy-diagnostics-' + $run + '.txt')
$shortId = $run.Substring(0, 12)
$utf8 = New-Object System.Text.UTF8Encoding($false)
$lines = New-Object 'System.Collections.Generic.List[string]'
function Note([string]$text) { [void]$lines.Add($text) }
function Fingerprint([string]$label, [string]$path) {
    if (Test-Path -LiteralPath $path -PathType Leaf) {
        $item = Get-Item -LiteralPath $path
        $hash = (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
        Note ("{0}: {1}; size={2}; SHA256={3}" -f $label, $item.FullName, $item.Length, $hash)
    } else {
        Note ("{0}: not found at {1}" -f $label, $path)
    }
}
function Write-Package([string]$path, [string]$json) {
    $stream = [System.IO.File]::Open($path, [System.IO.FileMode]::CreateNew, [System.IO.FileAccess]::ReadWrite, [System.IO.FileShare]::None)
    try {
        $zip = New-Object System.IO.Compression.ZipArchive($stream, [System.IO.Compression.ZipArchiveMode]::Create, $true)
        try {
            $entry = $zip.CreateEntry('hodmod.json')
            $entryStream = $entry.Open()
            try {
                $bytes = $utf8.GetBytes($json)
                $entryStream.Write($bytes, 0, $bytes.Length)
            } finally { $entryStream.Dispose() }
        } finally { $zip.Dispose() }
    } finally { $stream.Dispose() }
}

Note 'BUILD ONLY: Creates two diagnostic .hodmod ZIPs. Does not launch or load the game, loader, proxy, or packages.'
Note 'NEVER ENABLE EITHER PACKAGE OR START THE GAME WITH ONE ENABLED. Addresses and bytes are placeholders.'
Note 'Equal expect/write values do not make it appropriate to enable a memory or code write.'
Note 'A later loader import changes loader state and requires separate user action; status alone is not native-code activation.'
Note ('UTC: ' + [DateTime]::UtcNow.ToString('o'))
Note ('Game root: ' + $root)
Note ('Work directory: ' + $work)
Note ''
Note '=== Selected input fingerprints before ==='
$backend = Join-Path $root 'HoD Editor\HoD Editor Files\tools\hodtools.exe'
$frontend = Join-Path $root 'HoD Editor\HoD Tools.exe'
$game = Join-Path $root 'harmonyrecomp.exe'
$proxy = Join-Path $root 'dxgi.dll'
Fingerprint 'Observed backend candidate' $backend
Fingerprint 'Front-end candidate' $frontend
Fingerprint 'Game' $game
Fingerprint 'Game-root proxy' $proxy
Note ''

$builds = @(@{ name = 'wrexxial-v0.6.0'; family = 'wrexxial'; tested = $false })
$memory = [ordered]@{
    format = 'hodmod'; format_version = 1; id = ('policy-memory-' + $shortId); version = 1
    title = 'Policy diagnostic - memory control'
    summary = 'Diagnostic only. Never enable or use in the game.'
    warning = 'Diagnostic placeholder. Do not enable or start the game with this mod.'
    needs = @('memory-patch'); builds = $builds
    groups = @(@{
        id = 'diagnostic'; when = 'module:dllalucard.dll'; families = @('wrexxial')
        writes = @(@{
            id = 'placeholder'; what = 'Placeholder only; do not enable.'
            target = @{ kind = 'guest-module'; module = 'dllalucard.dll'; rva = '0x40000' }
            value_kind = 'u32be'; expect = 10; write = 10
        })
    })
}
$code = [ordered]@{
    format = 'hodmod'; format_version = 1; id = ('policy-code-' + $shortId); version = 1
    title = 'Policy diagnostic - code capability'
    summary = 'Diagnostic only. Never enable or use in the game.'
    warning = 'Diagnostic placeholder. Do not enable or start the game with this mod.'
    needs = @('code-patch'); builds = $builds
    groups = @(@{
        id = 'diagnostic'; when = 'early'; families = @('wrexxial')
        writes = @(@{
            id = 'placeholder'; what = 'Placeholder only; do not enable.'
            target = @{ kind = 'host-rva'; rva = @{ 'wrexxial-v0.6.0' = '0x1000' } }
            expect = 'FF'; write = 'FF'
        })
    })
}

foreach ($spec in @(
    @{ Label = 'memory control'; File = 'policy-memory-control.hodmod'; Manifest = $memory },
    @{ Label = 'code capability'; File = 'policy-code-capability.hodmod'; Manifest = $code }
)) {
    $path = Join-Path $work $spec.File
    $json = ConvertTo-Json -InputObject $spec.Manifest -Depth 32
    Write-Package $path $json
    Note ('=== ' + $spec.Label + ' ===')
    Fingerprint 'Package' $path
    Note 'Manifest:'
    Note $json
    Note ''
}
Note '=== Selected input fingerprints after ==='
Fingerprint 'Observed backend candidate' $backend
Fingerprint 'Front-end candidate' $frontend
Fingerprint 'Game' $game
Fingerprint 'Game-root proxy' $proxy
Note ''
Note 'DONE. These are unvalidated diagnostic manifests based on the 0.5.0-SUPERALPHA reference; installed parser behavior may differ.'
Note 'No package has been imported, enabled, or tested by this builder. No status or loader policy is established.'
Note 'The selected before/after fingerprints are disk checks only, not a complete system-state audit.'
[System.IO.File]::WriteAllLines($report, $lines.ToArray(), $utf8)
Write-Host ('Build-only diagnostic report: ' + $report)
Write-Host ('Diagnostic package folder: ' + $work)
Write-Host 'Never enable either package. Send the report before importing anything.'
