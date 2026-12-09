$ErrorActionPreference = 'Stop'

function Stop-Setup($Message, $Code = 1) {
    [Console]::Error.WriteLine($Message)
    exit $Code
}

function Find-Application($Name, $Locations = @(), $OverrideName = '') {
    if ($OverrideName) {
        $overridePath = [Environment]::GetEnvironmentVariable($OverrideName)
        if ($overridePath) {
            if (-not (Test-Path -LiteralPath $overridePath -PathType Leaf)) {
                Stop-Setup "$OverrideName does not point to a file. Set it to the full path of $Name."
            }
            return (Get-Item -LiteralPath $overridePath).FullName
        }
    }
    foreach ($location in $Locations) {
        if (Test-Path -LiteralPath $location -PathType Leaf) { return $location }
    }
    $command = Get-Command -Name $Name -CommandType Application -ErrorAction SilentlyContinue |
        Select-Object -First 1
    if ($command) { return $command.Source }
}

function Find-UnderProgramFiles($RelativePath) {
    foreach ($base in @($env:ProgramW6432, $env:ProgramFiles, ${env:ProgramFiles(x86)})) {
        if ($base) { Join-Path $base $RelativePath }
    }
}

function Find-Python {
    # A readiness check must never trigger the Python Install Manager to download a runtime.
    $env:PYTHON_MANAGER_AUTOMATIC_INSTALL = 'false'
    if ($env:DCN_PYTHON_EXE) {
        $pythonPath = Find-Application 'python.exe' -OverrideName 'DCN_PYTHON_EXE'
        $candidates = @([PSCustomObject]@{ Name = [IO.Path]::GetFileName($pythonPath); Source = $pythonPath })
    } else {
        $candidates = Get-Command -Name 'python.exe', 'python3.exe', 'py.exe' -CommandType Application -All -ErrorAction SilentlyContinue
    }
    foreach ($candidate in $candidates) {
        $prefix = @()
        if ($candidate.Name -eq 'py.exe') {
            $prefix = @('-3')
        } elseif ($candidate.Source -like '*\Microsoft\WindowsApps\*') {
            continue
        }
        try {
            & $candidate.Source @prefix -B -c 'import http.server, sys; sys.exit(sys.version_info < (3, 10))' 2>$null | Out-Null
            if ($LASTEXITCODE -eq 0) {
                return [PSCustomObject]@{ Exe = $candidate.Source; Prefix = $prefix }
            }
        } catch {
            continue
        }
    }
}

$mode = if ($args.Count) { $args[0] } else { '--check' }
if ($args.Count -gt 1 -or $mode -notin '--check', '--smoke', '--install-wireshark', '--ensp', '--help') {
    Stop-Setup 'Unknown option. Run setup.bat --help.' 2
}
if ($mode -eq '--help') {
    Write-Output 'Usage: setup.bat [--check | --smoke | --install-wireshark | --ensp | --help]'
    Write-Output '  --check              Check the Lab 1 tools and loopback interface (default).'
    Write-Output '  --smoke              Capture one synthetic loopback HTTP exchange and check the result.'
    Write-Output '  --install-wireshark  Install Wireshark interactively with WinGet, then check Lab 1.'
    Write-Output '  --ensp               Check the classroom Windows tools for Labs 2-9.'
    exit 0
}

if ($mode -eq '--ensp') {
    $ensp = Find-Application 'eNSP.exe' (@(Find-UnderProgramFiles 'Huawei\eNSP\eNSP.exe') + @(Find-UnderProgramFiles 'eNSP\eNSP.exe')) 'DCN_ENSP_EXE'
    if (-not $ensp) {
        Stop-Setup 'Classic eNSP was not found. Use the approved classroom Windows environment or set DCN_ENSP_EXE to the full path of eNSP.exe.'
    }
    $vbox = Find-Application 'VBoxManage.exe' @(Find-UnderProgramFiles 'Oracle\VirtualBox\VBoxManage.exe') 'DCN_VBOXMANAGE_EXE'
    if (-not $vbox) {
        Stop-Setup 'VBoxManage.exe was not found. Use the VirtualBox version supplied for the classroom image or set DCN_VBOXMANAGE_EXE to its full path.'
    }

    Write-Output "eNSP: $ensp"
    $enspVersion = (Get-Item -LiteralPath $ensp).VersionInfo.ProductVersion
    if ($enspVersion) { Write-Output "eNSP build: $enspVersion" }
    try {
        $vboxVersion = & $vbox --version
        if ($LASTEXITCODE -ne 0 -or -not $vboxVersion) { throw 'Unable to read the VirtualBox version.' }
    } catch {
        Stop-Setup 'VBoxManage --version failed. Confirm that the course-approved VirtualBox installation is complete, then retry setup.bat --ensp.'
    }
    Write-Output "VirtualBox: $vboxVersion"
    try {
        $hostInfo = & $vbox list hostinfo
        if ($LASTEXITCODE -ne 0 -or -not $hostInfo) { throw 'Unable to query the VirtualBox host.' }
    } catch {
        Stop-Setup 'VBoxManage list hostinfo failed. Open VirtualBox to check its error, then verify the approved installation with your instructor and retry.'
    }
    Write-Output 'VirtualBox answered the host query. Compare the versions with the classroom instructions.'
    Write-Output 'To finish verification, boot one approved router in eNSP and run display version at its VRP prompt.'
    exit 0
}

$dumpcapLocations = @(Find-UnderProgramFiles 'Wireshark\dumpcap.exe')
$dumpcap = Find-Application 'dumpcap.exe' $dumpcapLocations 'DCN_DUMPCAP_EXE'
if ($mode -eq '--install-wireshark') {
    if ($dumpcap) {
        Write-Output 'Wireshark capture tools are already installed. Use the official installer with Npcap if the loopback check reports a problem.'
    } else {
        $winget = Find-Application 'winget.exe'
        if (-not $winget) {
            Stop-Setup 'WinGet is unavailable. Run the official Wireshark installer and include Npcap: https://www.wireshark.org/download.html'
        }
        Write-Output 'Select Install Npcap when the Wireshark installer asks.'
        try {
            & $winget install --id WiresharkFoundation.Wireshark --exact --source winget --interactive
            if ($LASTEXITCODE -ne 0) { throw 'WinGet did not complete the installation.' }
        } catch {
            Stop-Setup 'WinGet could not finish. Run the official Wireshark installer and include Npcap: https://www.wireshark.org/download.html'
        }
        $dumpcap = Find-Application 'dumpcap.exe' $dumpcapLocations 'DCN_DUMPCAP_EXE'
    }
}

if (-not $dumpcap) {
    Stop-Setup 'Wireshark capture tools were not found. Run setup.bat --install-wireshark or set DCN_DUMPCAP_EXE for a custom installation.'
}
$python = Find-Python
if (-not $python) {
    Stop-Setup 'Python 3.10 or newer was not found. Install Python from https://www.python.org/downloads/windows/, then reopen your terminal and retry.'
}
$checker = Join-Path $PSScriptRoot 'check_lab1.py'
if (-not (Test-Path -LiteralPath $checker -PathType Leaf)) {
    Stop-Setup 'check_lab1.py is missing. Keep all the files in setup_lab together.'
}
$pythonArgs = @($python.Prefix) + @('-B', $checker, '--dumpcap', $dumpcap)
if ($mode -eq '--smoke') { $pythonArgs += '--smoke' }
& $python.Exe @pythonArgs
exit $LASTEXITCODE
