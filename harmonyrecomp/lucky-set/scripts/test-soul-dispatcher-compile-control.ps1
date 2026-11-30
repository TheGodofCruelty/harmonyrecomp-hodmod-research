# Compile-only control for the unmodified Soul ability dispatcher source.
# Run from the game root. This does not link or launch the game.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$work = Join-Path $research ('soul-dispatcher-compile-control-' + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($work)
$tmp = Join-Path $work 'temp'
[void][IO.Directory]::CreateDirectory($tmp)

$sourceRoot = Join-Path $root '.setup\package\src'
$generated = Join-Path $sourceRoot 'generated\default'
$sdk = Join-Path $root '.setup\package\sdk\include'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$source = Join-Path $generated 'harmonyrecomp_recomp.21.cpp'
$exe = Join-Path $root 'harmonyrecomp.exe'
$installedObject = Join-Path $sourceRoot 'out\build\win-amd64-release\CMakeFiles\harmonyrecomp.dir\generated\default\harmonyrecomp_recomp.21.cpp.obj'
$copy = Join-Path $work 'harmonyrecomp_recomp.21.cpp'
$obj = Join-Path $work 'harmonyrecomp_recomp.21.cpp.obj'
$dep = Join-Path $work 'harmonyrecomp_recomp.21.cpp.obj.d'
$rsp = Join-Path $work 'compile.rsp'
$stdout = Join-Path $work 'compiler-stdout.txt'
$stderr = Join-Path $work 'compiler-stderr.txt'
$reportPath = Join-Path $work 'compile-control-report.txt'
$expected = '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
$lines = [Collections.Generic.List[string]]::new()
$lines.Add('SOUL DISPATCHER: UNMODIFIED COMPILE-ONLY CONTROL')
$lines.Add('No linking, game launch, game-memory access or intentional installation changes.')
$lines.Add('Local paths may contain personal information.')
$lines.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$lines.Add('Work directory: ' + $work)
$lines.Add('')
$oldTemp = $env:TEMP
$oldTmp = $env:TMP
$failed = $false

function Get-FileFingerprint([string]$Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) { return 'NOT FOUND' }
    return (Get-FileHash -LiteralPath $Path -Algorithm SHA256).Hash
}

try {
    foreach ($path in @($clang, $source)) {
        if (-not (Test-Path -LiteralPath $path -PathType Leaf)) {
            throw "Required file not found: $path"
        }
    }
    foreach ($path in @($sourceRoot, $generated, $sdk)) {
        if (-not (Test-Path -LiteralPath $path -PathType Container)) {
            throw "Required include directory not found: $path"
        }
    }

    $sourceBefore = Get-FileFingerprint $source
    $exeBefore = Get-FileFingerprint $exe
    $objectBefore = Get-FileFingerprint $installedObject
    $lines.Add('Compiler SHA-256: ' + (Get-FileFingerprint $clang))
    $lines.Add('Installed source SHA-256 before: ' + $sourceBefore)
    $lines.Add('Installed executable SHA-256 before: ' + $exeBefore)
    $lines.Add('Installed object SHA-256 before: ' + $objectBefore)
    if ($sourceBefore -ne $expected) {
        throw 'Source hash differs from the captured baseline; no compilation attempted.'
    }

    Copy-Item -LiteralPath $source -Destination $copy
    $copyBefore = Get-FileFingerprint $copy
    $lines.Add('Copied source SHA-256 before: ' + $copyBefore)
    if ($copyBefore -ne $expected) { throw 'Copied source hash mismatch; no compilation attempted.' }

    # Clang's GNU-style response parser can consume Windows backslashes as
    # escapes even inside quotes. Use forward slashes for every path in the
    # response file; retain quotes for paths with spaces and escaped quotes for
    # the string-valued macro definitions. Headers are read in place.
    $rspSourceRoot = $sourceRoot.Replace('\', '/')
    $rspSourceSrc = (Join-Path $sourceRoot 'src').Replace('\', '/')
    $rspGenerated = $generated.Replace('\', '/')
    $rspSdk = $sdk.Replace('\', '/')
    $rspTracy = (Join-Path $sdk 'tracy').Replace('\', '/')
    $rspDxc = (Join-Path $sdk 'dxc').Replace('\', '/')
    $rspObj = $obj.Replace('\', '/')
    $rspDep = $dep.Replace('\', '/')
    $rspCopy = $copy.Replace('\', '/')
    $argsForClang = @(
        '-DHARMONYRECOMP_VERSION=\"v0.6.0\"'
        '-DREXGLUE_BUILD_CONFIG=\"Release\"'
        '-DREX_FUNC_TABLE_BASE=0x8C000000ull'
        '-DREX_HAS_D3D12=1'
        '-DSPDLOG_COMPILED_LIB'
        '-DSPDLOG_FMT_EXTERNAL'
        '-DTRACY_DELAYED_INIT'
        '-DTRACY_ENABLE'
        '-DTRACY_FIBERS'
        '-DTRACY_IMPORTS'
        '-DTRACY_MANUAL_LIFETIME'
        '-DTRACY_ON_DEMAND'
        '-O3'
        '-DNDEBUG'
        '-std=gnu++23'
        '-D_DLL'
        '-D_MT'
        '-Xclang'
        '--dependent-lib=msvcrt'
        '-msse4.1'
        ('"-I{0}"' -f $rspSourceRoot)
        ('"-I{0}"' -f $rspSourceSrc)
        ('"-I{0}"' -f $rspGenerated)
        '-isystem'
        ('"{0}"' -f $rspSdk)
        '-isystem'
        ('"{0}"' -f $rspTracy)
        '-isystem'
        ('"{0}"' -f $rspDxc)
        '-MD'
        '-MT'
        ('"{0}"' -f $rspObj)
        '-MF'
        ('"{0}"' -f $rspDep)
        '-o'
        ('"{0}"' -f $rspObj)
        '-c'
        ('"{0}"' -f $rspCopy)
    )
    [IO.File]::WriteAllLines($rsp, [string[]]$argsForClang, [Text.UTF8Encoding]::new($false))
    $lines.Add('')
    $lines.Add('=== Compiler response file ===')
    foreach ($arg in $argsForClang) { $lines.Add($arg) }
    $lines.Add('')
    $lines.Add('Compiler started; only the copied source is compiled.')
    Write-Host 'Compiling the unmodified source copy. This may take a few minutes...'
    $env:TEMP = $tmp
    $env:TMP = $tmp
    $process = Start-Process -FilePath $clang -ArgumentList ('"@{0}"' -f $rsp) `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    $lines.Add('Compiler exit code: ' + $process.ExitCode)
    $lines.Add('Output object SHA-256: ' + (Get-FileFingerprint $obj))
    $lines.Add('Dependency file SHA-256: ' + (Get-FileFingerprint $dep))
    if ($process.ExitCode -ne 0 -or -not (Test-Path -LiteralPath $obj -PathType Leaf)) {
        $failed = $true
        $lines.Add('RESULT: compile failed or output object missing.')
    } else {
        $lines.Add('RESULT: compile succeeded; object only, not linked or run.')
    }
} catch {
    $failed = $true
    $lines.Add('ERROR: ' + ($_ | Out-String).Trim())
} finally {
    $env:TEMP = $oldTemp
    $env:TMP = $oldTmp
    $lines.Add('')
    $lines.Add('=== Final fingerprints ===')
    foreach ($entry in @(
        @{ Name = 'Installed source'; Path = $source }
        @{ Name = 'Copied source'; Path = $copy }
        @{ Name = 'Installed executable'; Path = $exe }
        @{ Name = 'Installed object'; Path = $installedObject }
    )) {
        try { $lines.Add($entry.Name + ' SHA-256 after: ' + (Get-FileFingerprint $entry.Path)) }
        catch { $lines.Add($entry.Name + ' SHA-256 after: ERROR ' + $_.Exception.Message) }
    }
    foreach ($entry in @(
        @{ Name = 'Compiler stdout'; Path = $stdout }
        @{ Name = 'Compiler stderr'; Path = $stderr }
    )) {
        $lines.Add('')
        $lines.Add('=== ' + $entry.Name + ' ===')
        if (Test-Path -LiteralPath $entry.Path -PathType Leaf) {
            $lines.Add([IO.File]::ReadAllText($entry.Path))
        } else { $lines.Add('(not produced)') }
    }
    [IO.File]::WriteAllLines($reportPath, [string[]]$lines, [Text.UTF8Encoding]::new($false))
    Write-Host "Report: $reportPath"
    Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $reportPath -Algorithm SHA256).Hash)"
    if ($failed) { Write-Host 'Control did not complete successfully; send the report for diagnosis.' }
    else { Write-Host 'Compile-only control completed. No game executable was built or launched.' }
}
