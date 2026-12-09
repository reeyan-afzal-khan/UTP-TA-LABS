# Set up the networking labs

[Course guide](../README.md) · [Toolkit chapter](../chapters/00-toolkit.typ)

| Start here | Where to work | Ready when |
| --- | --- | --- |
| **Lab 1** · Inspect packets in Wireshark | Windows, macOS, or desktop Linux | The local practice page responds and Wireshark records its packets |
| **Labs 2–9 and group project** · Build topologies in classic Huawei eNSP | An instructor-approved Windows PC, remote desktop, or VM | An assigned router boots and returns `display version` in its console |

## 1. Set up Wireshark for Lab 1

Open a terminal in the `DATA COMMUNICATION & NETWORKING` folder. Install Python 3.10 or newer and curl. Keep Wireshark, the practice server, and curl on the same operating system so they use the same loopback interface. [Python downloads](https://www.python.org/downloads/)

| Platform | Install Wireshark and enable live capture |
| --- | --- |
| **Windows** | Run `.\setup_lab\setup.bat --install-wireshark` to start the interactive WinGet install, or use the signed installer. Include **Npcap**. Use `python --version` or `py -3 --version` to check Python. Use `curl.exe --version` to check curl. [Wireshark for Windows](https://www.wireshark.org/docs/wsug_html_chunked/ChBuildInstallWinInstall.html) |
| **macOS** | Run `sh setup_lab/setup.sh --install-wireshark` to open the official download page. Install Wireshark in Applications and run **Install ChmodBPF.pkg** from the disk image so your account can capture packets. Check `python3 --version` and `curl --version`. [Wireshark for macOS](https://www.wireshark.org/docs/wsug_html_chunked/ChBuildInstallOSXInstall.html) |
| **Linux** | Use your distribution's package manager. On Debian or Ubuntu, `sh setup_lab/setup.sh --install-wireshark` installs Wireshark, Python 3, and curl. Follow the distribution's capture-permissions instructions and sign out and back in if your group membership changes. [Linux capture privileges](https://wiki.wireshark.org/CaptureSetup/CapturePrivileges) |

### Check your setup

| Action | Windows PowerShell | macOS or Linux |
| --- | --- | --- |
| Check Python, curl, and the capture interface | `.\setup_lab\setup.bat --check` | `sh setup_lab/setup.sh --check` |
| Verify a live capture | `.\setup_lab\setup.bat --smoke` | `sh setup_lab/setup.sh --smoke` |

Look for `Lab 1 smoke test passed`. The test starts the practice page on `127.0.0.1` using a temporary port, requests it with curl, and verifies that Wireshark's capture utility records traffic for that port on loopback. It removes the temporary capture when it finishes. The test runs locally after installation.

For a custom installation, set `DCN_PYTHON_EXE` or `DCN_DUMPCAP_EXE` to the full path to the executable before running the launcher.

### Make the capture you will use in Lab 1

1. Open Wireshark and start capturing on loopback. In Windows, choose the Npcap loopback adapter. On macOS it is `lo0`, and on Linux it is usually `lo`.
2. In terminal A, run `python setup_lab/serve_lab1.py` on Windows or `python3 setup_lab/serve_lab1.py` on macOS/Linux. Use `py -3` in place of `python` if you installed the Windows launcher. Keep this terminal open.
3. In terminal B, use `curl.exe --noproxy "*" --http1.1 http://127.0.0.1:8000/` on Windows or the same command with `curl` on macOS/Linux. Look for **Loopback request received**.
4. Stop the capture, apply `tcp.port == 8000`, and identify the TCP handshake, HTTP `GET`, and `200 OK` response. Save your `.pcapng` and stop the practice server with Ctrl+C. Follow the [Lab 1 sheet](../labs/01-wireshark-capture.typ) for submission evidence.

## 2. Set up classic eNSP for Labs 2–9

1. Use the classroom Windows desktop, or get the exact classic eNSP, VirtualBox, and VRP device package from your instructor. The lab sheets use classic eNSP and the commands for the assigned images. Huawei documents eNSP Pro separately. [Huawei simulator documentation](https://info.support.huawei.com/info-finder/encyclopedia/en/eNSP%2BPro.html)
2. From the course folder **inside Windows**, run `.\setup_lab\setup.bat --ensp`. Compare the reported versions with the approved class versions. This preflight checks the installation paths and whether VirtualBox responds. Set `DCN_ENSP_EXE` and `DCN_VBOXMANAGE_EXE` to the full executable paths for a custom install.
3. Open eNSP, create a topology, and start one of the assigned routers. Open its console and wait for a VRP prompt such as `<Huawei>`. Run `display version` and `display interface brief`. The first confirms the image responds, and the second tells you which port names to use. Continue with the two-router exercise in [Lab 2](../labs/02-ensp-vrp.typ).

From macOS or Linux, use the instructor's remote Windows desktop or a classroom PC. Use a supplied VM if your instructor has confirmed that the VM and host support the required virtualization. A classroom or remote Windows desktop is the practical route on Apple Silicon and Windows on Arm.

## If you get stuck

| What you see | What to check |
| --- | --- |
| The test cannot open the loopback interface | Check Npcap on Windows, ChmodBPF on macOS, or capture permissions on Linux. Restart the terminal after membership changes. |
| The practice server cannot bind port `8000` | Close your other practice server, or run `serve_lab1.py --port 8001`. Change `8000` to `8001` in the curl URL and display filter. |
| Wireshark lists TCP packets but shows no HTTP | Use **Analyze → Decode As** and select HTTP for the server's TCP port. [Wireshark Decode As](https://www.wireshark.org/docs/wsug_html_chunked/ChCustProtocolDissectionSection.html) |
| The eNSP router stays at boot or the console stays blank | Check the approved VirtualBox and VRP image versions and virtualization support with your instructor. Record the router model and the console or startup message. |
| A VRP command rejects an interface name | Use `display interface brief` and match the actual port names to the topology. The WAN lab may require a serial module in the assigned router. |
