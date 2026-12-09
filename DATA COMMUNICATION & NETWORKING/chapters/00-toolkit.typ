#import "/.shared/typst/utp.typ": *
#unit("chapters", "00-toolkit")

= Your Toolkit and Environment Setup <ch:toolkit>

#chapterguide[Use Windows, macOS, or desktop Linux for Lab~1. Arrange classroom Windows access for Labs~2--9.][Verify that Wireshark sees an interface and a virtual router reaches a VRP prompt.]

#conceptfig([Verify a packet capture first, then verify a router console.], [Lab~1 uses your computer. The remaining labs use the course's Windows simulation environment.], label: <fig:network-setup-paths>)[
  #canvas({
    let step = (..utpbox, min-width: 3.25, min-height: 0.88)
    node((0, 0), [Windows, macOS, or Linux], name: "host", ..step)
    node((4.0, 0), [Wireshark], name: "wireshark", ..step)
    node((8.0, 0), [Loopback capture], name: "loopback", ..step, fill: pale-teal, draw: teal)
    node((0, -1.6), [Classroom Windows], name: "windows", ..step)
    node((4.0, -1.6), [eNSP and VRP], name: "ensp", ..step)
    node((8.0, -1.6), [Responsive router CLI], name: "console", ..step, fill: pale-teal, draw: teal)
    for (a, b) in (("host", "wireshark"), ("wireshark", "loopback"), ("windows", "ensp"), ("ensp", "console")) {
      connect(a, b, ..utparrow)
    }
  })
]

Open `setup_lab/README.md` in the course folder for the installation steps and platform commands.

== Prepare Wireshark for Lab 1

Install #link("https://www.wireshark.org/download.html")[Wireshark], Python~3.10 or newer, and curl. Include Npcap in the Windows installer. On macOS, install ChmodBPF from the disk image. On Linux, follow your distribution's Wireshark capture-permission instructions.

From this course folder, run `.\setup_lab\setup.bat --smoke` in Windows PowerShell, or `sh setup_lab/setup.sh --smoke` in the macOS or Linux terminal. The smoke test makes a local HTTP request and confirms that Wireshark records its packets on loopback. Use `--check` for a quick dependency and interface check. Then follow Lab~1 to create your own capture in Wireshark.

== Prepare eNSP for Labs 2--9

Use the instructor-approved Windows classroom PC, remote desktop, or supported Windows VM image. The practicals use classic eNSP, the VRP device images supplied for the class, and the VirtualBox version paired with that image.

+ Run `.\setup_lab\setup.bat --ensp` inside the Windows environment. Confirm that it finds eNSP, reports the approved versions, and can query VirtualBox.
+ In eNSP, place and boot one of the assigned routers. Open its console and wait for the VRP prompt.
+ Run `display version` and `display interface brief` to confirm the console responds and see the actual interface names. Then proceed to Lab~2.

If a device stays at boot, record the console message and verify the assigned image, VirtualBox version, and virtualization support with your instructor.
