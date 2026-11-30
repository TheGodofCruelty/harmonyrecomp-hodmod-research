# Unmodified recompiled-object link control. Run from the game root.
# Uses the hash-checked compile-control object in place of release object .21; outputs only under Research.
# Does not invoke Ninja, compile, modify an ability, run the output, or install it.
$ErrorActionPreference = 'Stop'
$root = (Get-Location).ProviderPath
$research = Join-Path $root 'Research'
[void][IO.Directory]::CreateDirectory($research)
$work = Join-Path $research ('soul-dispatcher-recompiled-link-control-' + [guid]::NewGuid().ToString('N'))
[void][IO.Directory]::CreateDirectory($work)
$tmp = Join-Path $work 'temp'
[void][IO.Directory]::CreateDirectory($tmp)
$build = Join-Path $root '.setup\package\src\out\build\win-amd64-release'
$ninja = Join-Path $build 'build.ninja'
$clang = Join-Path $root '.setup\toolchain\llvm\bin\clang++.exe'
$lld = Join-Path $root '.setup\toolchain\llvm\bin\lld-link.exe'
$gameExe = Join-Path $root 'harmonyrecomp.exe'
$releaseExe = Join-Path $build 'harmonyrecomp.exe'
$object21 = Join-Path $build 'CMakeFiles\harmonyrecomp.dir\generated\default\harmonyrecomp_recomp.21.cpp.obj'
$sdkLib = Join-Path $root '.setup\package\sdk\lib'
$compileWork = Join-Path $research 'soul-dispatcher-compile-control-c5253169eb3c4f81b8386f8f87a551cd'
$compiledObject = Join-Path $compileWork 'harmonyrecomp_recomp.21.cpp.obj'
$compiledSource = Join-Path $compileWork 'harmonyrecomp_recomp.21.cpp'
$rsp = Join-Path $work 'link.rsp'
$outExe = Join-Path $work 'harmonyrecomp-link-control.exe'
$map = Join-Path $work 'harmonyrecomp-link-control.map'
$implib = Join-Path $work 'harmonyrecomp-link-control.lib'
$pdb = Join-Path $work 'harmonyrecomp-link-control.pdb'
$stdout = Join-Path $work 'link-stdout.txt'
$stderr = Join-Path $work 'link-stderr.txt'
$reportPath = Join-Path $work 'link-control-report.txt'
$log = [Collections.Generic.List[string]]::new()
$inputs = [Collections.Generic.List[string]]::new()
$inputHashes = @{}
$oldTemp = $env:TEMP
$oldTmp = $env:TMP
$completed = $false

function Fingerprint([string]$path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { return 'NOT FOUND' }
    return (Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash
}
function QuotedForward([string]$path) {
    if ($path.Contains('"')) { throw 'A path contains a quote; refusing response file.' }
    return '"' + $path.Replace('\', '/') + '"'
}
function Add-CheckedInput([string]$path) {
    if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw "Required input missing: $path" }
    if (-not $inputHashes.ContainsKey($path)) {
        $hash = Fingerprint $path
        $inputs.Add($path)
        $inputHashes[$path] = $hash
        $log.Add(('INPUT SHA-256 {0}  {1}' -f $hash, $path))
    }
}
function ExpectHash([string]$name, [string]$path, [string]$expected) {
    $actual = Fingerprint $path
    $log.Add(('{0}: {1}; {2}' -f $name, $actual, $path))
    if ($actual -ne $expected) { throw "$name is missing or differs from the captured baseline; link not attempted." }
}

$log.Add('SOUL DISPATCHER: UNMODIFIED RECOMPILED-OBJECT LINK-ONLY CONTROL')
$log.Add('Outputs and temporary files under Research; no Ninja, compile, game launch, or intentional installation writes.')
$log.Add('Local paths and environment values can contain personal information.')
$log.Add('UTC: ' + [DateTime]::UtcNow.ToString('o'))
$log.Add('Work directory: ' + $work)
try {
    # This parser intentionally accepts only the previously captured simple Ninja
    # syntax. Fail closed rather than guessing how to unescape a different build.
    if ($root -match '[\s$"\r\n]') { throw 'Game root contains whitespace, dollar sign or quote; this restricted parser cannot safely reproduce the recipe.' }
    ExpectHash 'build.ninja SHA-256' $ninja 'C4819CC11C034455232258A07B6C7BF42EDF7A1A41FC8E980251302CB4BB7089'
    ExpectHash 'clang++ SHA-256' $clang '57E32B1EA2456F12F97BF802453171BBFF12D56B2C486B4ECA0C75343C0CDA2C'
    ExpectHash 'lld-link SHA-256' $lld '6590AC0122CD5E11FCD05CC9CD5B7AD01CB89961487B9B81C4330FB59ABCB5D9'
    ExpectHash 'Game executable SHA-256 before' $gameExe '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
    ExpectHash 'Release executable SHA-256 before' $releaseExe '93FCF4A3980200B4481B605214F6D3EF4E672FE2941F7BDBEDF6717202231A5B'
    ExpectHash 'Dispatcher object SHA-256 before' $object21 'EBC1589F0273E79AE575587FA76B953C3093B7B6034184F129A196FA44D03024'
    ExpectHash 'Copied unmodified source SHA-256' $compiledSource '8373AE068A848E5ACAD52DBB2DFA54DC3F9F955EB3AA5F478A4BDB185A1F46DD'
    ExpectHash 'Recompiled dispatcher object SHA-256' $compiledObject 'CC0321E2BC1FA274ACBCD94C72983D0BB14DEE2B3476009500D247B0F4FE4ADC'
    Add-CheckedInput $compiledSource
    $lines = [IO.File]::ReadAllLines($ninja)
    $matches = @($lines | Where-Object { $_ -match '^build harmonyrecomp\.exe: CXX_EXECUTABLE_LINKER__harmonyrecomp_Release ' })
    if ($matches.Count -ne 1) { throw 'Expected exactly one captured executable link rule.' }
    $line = $matches[0]
    $prefix = 'build harmonyrecomp.exe: CXX_EXECUTABLE_LINKER__harmonyrecomp_Release '
    $pipe = $line.IndexOf(' | ', $prefix.Length)
    if ($pipe -lt 0) { throw 'Explicit and implicit inputs could not be separated safely.' }
    $objectTokens = @($line.Substring($prefix.Length, $pipe - $prefix.Length) -split '\s+' | Where-Object { $_ })
    if ($objectTokens.Count -lt 2 -or @($objectTokens | Where-Object { $_ -like '*harmonyrecomp_recomp.21.cpp.obj' }).Count -ne 1) {
        throw 'Unexpected explicit object list or missing unique dispatcher object.'
    }
    $blockStart = [Array]::IndexOf($lines, $line)
    $libLine = $null
    for ($i = $blockStart + 1; $i -lt $lines.Length -and $lines[$i].Trim().Length -gt 0; $i++) {
        if ($lines[$i] -match '^  LINK_LIBRARIES = (.*)$') {
            if ($null -ne $libLine) { throw 'Multiple LINK_LIBRARIES lines.' }
            $libLine = $Matches[1]
        }
        if ($lines[$i] -match '^  LINK_PATH =\s*(\S.*)$') { throw 'Nonempty LINK_PATH is unsupported by this restricted control.' }
    }
    if ([string]::IsNullOrWhiteSpace($libLine)) { throw 'LINK_LIBRARIES missing.' }
    $argsForClang = [Collections.Generic.List[string]]::new()
    foreach ($arg in @('-nostartfiles', '-nostdlib', '-O3', '-DNDEBUG', '-D_DLL', '-D_MT', '-Xclang', '--dependent-lib=msvcrt', '-Xlinker', '/subsystem:windows', '-Xlinker')) { $argsForClang.Add($arg) }
    $argsForClang.Add((QuotedForward ('/MAP:' + $map)))
    $argsForClang.Add('-fuse-ld=lld-link')
    $seen = @{}
    $substitutionCount = 0
    $log.Add('')
    $log.Add('=== Explicit objects and absolute SDK library inputs ===')
    foreach ($token in $objectTokens) {
        if ($token -notmatch '^CMakeFiles/harmonyrecomp\.dir/[A-Za-z0-9_./-]+\.obj$' -or $token.Contains('..')) { throw "Unsupported object token: $token" }
        $path = [IO.Path]::GetFullPath((Join-Path $build $token.Replace('/', '\')))
        if ($seen.ContainsKey($path)) { throw "Duplicate object: $path" }
        $seen[$path] = $true
        Add-CheckedInput $path
        if ([string]::Equals($path, $object21, [StringComparison]::OrdinalIgnoreCase)) {
            $substitutionCount++
            $log.Add('SUBSTITUTED existing dispatcher object with the hash-checked recompiled object: ' + $compiledObject)
            Add-CheckedInput $compiledObject
            $argsForClang.Add((QuotedForward $compiledObject))
        } else {
            $argsForClang.Add((QuotedForward $path))
        }
    }
    if ($substitutionCount -ne 1) { throw 'Exactly one dispatcher object must be substituted; link not attempted.' }
    $libTokens = @($libLine -split '\s+' | Where-Object { $_ })
    foreach ($token in $libTokens) {
        if ($token -match '^-l[A-Za-z0-9_.-]+$') {
            # System library resolution is performed by Clang/lld in this shell;
            # the -l name alone does not prove which file is selected.
            $argsForClang.Add($token)
        } elseif ($token -match '^[A-Za-z]:/[A-Za-z0-9_./-]+\.lib$' -and -not $token.Contains('..')) {
            $path = [IO.Path]::GetFullPath($token.Replace('/', '\'))
            $sdkPrefix = [IO.Path]::GetFullPath($sdkLib).TrimEnd('\') + '\'
            if (-not $path.StartsWith($sdkPrefix, [StringComparison]::OrdinalIgnoreCase)) { throw "Unexpected absolute library: $path" }
            Add-CheckedInput $path
            $argsForClang.Add((QuotedForward $path))
        } else { throw "Unsupported library token: $token" }
    }
    foreach ($arg in @('-o', (QuotedForward $outExe), '-Xlinker', '/MANIFEST:EMBED', '-Xlinker', (QuotedForward ('/implib:' + $implib)), '-Xlinker', (QuotedForward ('/pdb:' + $pdb)), '-Xlinker', '/version:0.0')) { $argsForClang.Add($arg) }
    $log.Add('Explicit object count: ' + $objectTokens.Count)
    $log.Add('Library token count: ' + $libTokens.Count)
    $log.Add('')
    $log.Add('=== Current process library environment ===')
    foreach ($name in @('LIB', 'LIBPATH', 'INCLUDE', 'VCToolsInstallDir', 'WindowsSdkDir', 'WindowsSDKVersion')) {
        $value = [Environment]::GetEnvironmentVariable($name, 'Process')
        if ([string]::IsNullOrEmpty($value)) { $value = '(unset)' }
        $log.Add(('{0}={1}' -f $name, $value))
    }
    [IO.File]::WriteAllLines($rsp, [string[]]$argsForClang, [Text.UTF8Encoding]::new($false))
    $log.Add('')
    $log.Add('=== Clang response file ===')
    foreach ($arg in $argsForClang) { $log.Add($arg) }
    $log.Add('')
    $log.Add('Starting link with exactly one substituted, hash-checked unmodified compile-control object.')
    Write-Host 'Linking with the unmodified recompiled dispatcher object into Research. The output will not be run...'
    $env:TEMP = $tmp
    $env:TMP = $tmp
    $process = Start-Process -FilePath $clang -ArgumentList ('"@{0}"' -f $rsp) `
        -WorkingDirectory $work -NoNewWindow -Wait -PassThru `
        -RedirectStandardOutput $stdout -RedirectStandardError $stderr
    $log.Add('Link exit code: ' + $process.ExitCode)
    $log.Add('Output executable SHA-256: ' + (Fingerprint $outExe))
    $log.Add('Output map SHA-256: ' + (Fingerprint $map))
    $log.Add('Output import library SHA-256: ' + (Fingerprint $implib))
    $log.Add('Output PDB SHA-256: ' + (Fingerprint $pdb))
    if ($process.ExitCode -eq 0 -and (Test-Path -LiteralPath $outExe -PathType Leaf)) {
        $completed = $true
        $log.Add('RESULT: link succeeded; output was not run or installed.')
    } else { $log.Add('RESULT: link failed or executable missing; output was not run or installed.') }
} catch {
    $log.Add('ERROR: ' + ($_ | Out-String).Trim())
} finally {
    $env:TEMP = $oldTemp
    $env:TMP = $oldTmp
    $log.Add('')
    $log.Add('=== Final fingerprints ===')
    foreach ($entry in @(@{Name='Game executable';Path=$gameExe}, @{Name='Release executable';Path=$releaseExe}, @{Name='Dispatcher object';Path=$object21}, @{Name='build.ninja';Path=$ninja})) {
        try { $log.Add($entry.Name + ' SHA-256 after: ' + (Fingerprint $entry.Path)) }
        catch { $log.Add($entry.Name + ' fingerprint error: ' + $_.Exception.Message) }
    }
    $changed = 0
    foreach ($path in $inputs) {
        try {
            $after = Fingerprint $path
            if ($after -ne $inputHashes[$path]) { $changed++; $log.Add(('INPUT CHANGED: {0}; after {1}' -f $path, $after)) }
        } catch { $changed++; $log.Add(('INPUT RECHECK ERROR: {0}; {1}' -f $path, $_.Exception.Message)) }
    }
    $log.Add('Tracked original objects, SDK libraries and compile-control inputs changed or unreadable: ' + $changed)
    foreach ($entry in @(@{Name='Link stdout';Path=$stdout}, @{Name='Link stderr';Path=$stderr})) {
        $log.Add('')
        $log.Add('=== ' + $entry.Name + ' ===')
        if (Test-Path -LiteralPath $entry.Path -PathType Leaf) { $log.Add([IO.File]::ReadAllText($entry.Path)) }
        else { $log.Add('(not produced)') }
    }
    [IO.File]::WriteAllLines($reportPath, [string[]]$log, [Text.UTF8Encoding]::new($false))
    Write-Host "Report: $reportPath"
    Write-Host "Report SHA-256: $((Get-FileHash -LiteralPath $reportPath -Algorithm SHA256).Hash)"
    if ($completed) { Write-Host 'Link control completed. Do not run the output.' }
    else { Write-Host 'Link control did not complete. Send the report for diagnosis.' }
}
