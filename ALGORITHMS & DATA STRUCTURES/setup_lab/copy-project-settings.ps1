# setup.bat passes paths through the environment to preserve spaces and CMD metacharacters.
$ErrorActionPreference = 'Stop'
$source = $env:UTP_SRC
$destination = $env:UTP_DST
$bin = ([string]$env:UTP_BIN).TrimEnd('\')
$debugger = $env:UTP_DBG
if (-not $debugger) { $debugger = 'gdb.exe' }
$defaultBin = 'C:\msys64\ucrt64\bin'

New-Item -ItemType Directory -Force -Path $destination | Out-Null
foreach ($template in Get-ChildItem -LiteralPath $source -Filter '*.json') {
    $contents = [IO.File]::ReadAllText($template.FullName)
    if ($bin) {
        $contents = $contents.Replace($defaultBin.Replace('\', '\\'), $bin.Replace('\', '\\'))
        $contents = $contents.Replace($defaultBin.Replace('\', '/'), $bin.Replace('\', '/'))
    }

    if ($template.Name -eq 'launch.json') {
        $configuredBin = $defaultBin
        if ($bin) { $configuredBin = $bin }
        $configuredDebugger = Join-Path $configuredBin 'gdb.exe'
        $contents = $contents.Replace($configuredDebugger.Replace('\', '\\'), $debugger.Replace('\', '\\'))
    }

    $target = Join-Path $destination $template.Name
    if (Test-Path -LiteralPath $target) {
        if ([IO.File]::ReadAllText($target) -ceq $contents) { continue }
        $backup = "$target.bak"
        $suffix = 2
        while (Test-Path -LiteralPath $backup) {
            $backup = "$target.bak.$suffix"
            $suffix++
        }
        Copy-Item -LiteralPath $target -Destination $backup
        Write-Output "       kept your previous $($template.Name) as $(Split-Path -Leaf $backup)"
    }
    [IO.File]::WriteAllText($target, $contents)
}
