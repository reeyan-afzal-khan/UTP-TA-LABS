# Data Communication & Networking

Read packet captures in Wireshark and build working routed, switched and WAN topologies in Huawei eNSP. The course includes nine labs and a group project. Classroom validation of the eNSP configurations is pending.

**Before you start.** Lab 1 runs on Windows, macOS or Linux. For Labs 2–9, get access to the instructor-approved Windows environment with classic eNSP and its assigned device images.

## 1. Set up the lab

Open a terminal in this course folder. Install Wireshark, Python 3.10 or newer, and curl using the [setup guide](setup_lab/README.md). Then verify that Wireshark can record a request on your own machine.

| Platform | Verify a Lab 1 capture |
| --- | --- |
| Windows PowerShell | `.\setup_lab\setup.bat --smoke` |
| macOS or Linux | `sh setup_lab/setup.sh --smoke` |

For Labs 2–9, run `.\setup_lab\setup.bat --ensp` in the Windows environment. Then start a router and confirm that its VRP console responds to `display version`.

## 2. Run the first lab

1. Review [layers and addresses](chapters/01-foundation.typ) and the [Wireshark chapter](chapters/02-wireshark.typ).
2. Open [Lab 1](labs/01-wireshark-capture.typ), start the course's practice page, and capture the loopback exchange in Wireshark.
3. Apply `tcp.port == 8000`, identify the TCP handshake and the `200 OK` response, and save the `.pcapng` and the evidence requested in the lab checklist.

## 3. Find the remaining labs

Read the chapter for each lab, then follow the lab sheet and collect the evidence in its checklist. The [worked configurations](labs/configs/) contain command blocks by device. Match interface names to the assigned VRP image.

| Lab | Lab sheet | Read first |
| --- | --- | --- |
| 1 | [Capture, filter and read a live conversation](labs/01-wireshark-capture.typ) | [Wireshark](chapters/02-wireshark.typ) |
| 2 | [Build a topology and use the VRP command line](labs/02-ensp-vrp.typ) | [eNSP and VRP](chapters/03-ensp-vrp.typ) |
| 3 | [Static routing and the backup route](labs/03-static-routing.typ) | [Static routing](chapters/04-static-routing.typ) |
| 4 | [Configure and verify OSPF](labs/04-ospf.typ) | [OSPF](chapters/05-ospf.typ) |
| 5 | [Run FTP on a working network](labs/05-ftp.typ) | [FTP](chapters/06-ftp.typ) |
| 6 | [Assign addresses with DHCP](labs/06-dhcp.typ) | [DHCP](chapters/07-dhcp.typ) |
| 7 | [Aggregate Ethernet links](labs/07-lacp.typ) | [LACP](chapters/08-lacp.typ) |
| 8 | [Configure VLANs](labs/08-vlan.typ) | [VLANs](chapters/09-vlan.typ) |
| 9 | [Configure WAN links with HDLC and PPP](labs/09-wan.typ) | [WAN links](chapters/10-wan.typ) |
| Project | [Build an integrated eNSP network](chapters/capstone-project.typ) | Labs 1–9 |

Use the [GitHub submission guide](../0.GIT-REPO-SUBMISSION/README.md) if your assignment brief requires a repository or commit link.

## If you get stuck

| What you see | What to check |
| --- | --- |
| Wireshark lists no interfaces | Follow the platform capture-permission steps in the [setup guide](setup_lab/README.md). |
| The router starts but its console stays blank | Check the assigned device image and compatible VirtualBox version. Capture the error message for your instructor. |
| A VRP command rejects an interface name | Run `display interface brief` on that device to find the local interface names. |
| The backup route test returns no replies | Check both directions. The worked static-routing example keeps a direct R3 return path while R1's forward path changes. |

## Keep reading

[Full book PDF](../.all-pdfs/data-communication-networking/DCN-Book.pdf) · [Course map](chapters/course-map.typ) · [VRP command reference](chapters/command-reference.typ) · [All courses](../README.md)

The [book source](main.typ) assembles chapters from `chapters/` and activities from `labs/`. Lab transcripts live in `labs/configs/`, figures live in `figures/`, and the platform launchers live in `setup_lab/`. Use the [Typst guide](../.typst-setup/README.md) with course code `DCN` to build the book or generate individual lab PDFs.
