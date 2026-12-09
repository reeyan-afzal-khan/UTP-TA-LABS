#import "/.shared/typst/utp.typ": *
#unit("labs", "08-vlan")

#labsection(8, label: <sec:lab08-vlan>)[VLANs: one switch, several networks]

#strong[Read.] Chapter~#ref(<ch:vlan>)

Compare access, trunk, and hybrid ports and show which hosts can communicate.

#include "visuals/08-flow.typ"

#labstep[Worked example · Two VLANs across one trunk]

#labsetup[Use fresh eNSP devices with classic VRP. Match interfaces with `display interface brief`. Apply each block to its named device and answer its prompts before moving on.]

#labstep[Configure S1]

Configure the access ports before connecting the hosts.

#lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab08-01.txt", lang: "terminal")

#labstep[Configure S2]

#lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab08-02.txt", lang: "terminal")

#labstep[Connect and address the hosts]

+ Cable GE0/0/24 between switches.
+ On each switch, use host port 1 for VLAN 10 and port 2 for VLAN 20.
+ Assign `192.168.10.11/24` and `192.168.10.12/24` in VLAN 10. Assign `192.168.20.11/24` and `192.168.20.12/24` in VLAN 20.
+ Leave gateways empty. Perform same-VLAN and cross-VLAN pings.

#labnext[same-VLAN peers can ping across the trunk and cross-VLAN pings fail.]

#labproject[Access, trunk, and hybrid ports --- and what each does to a tag][
  #labstep[Part A · What a VLAN actually separates]

  A switch floods broadcasts to every port. A VLAN restricts that flooding to a subset, which means one physical switch behaves as several independent switches.

  #note[
    Devices in different VLANs cannot reach each other #emph[at all] without a router, regardless of IP addressing. Putting them in the same subnet changes nothing --- the frames never leave their broadcast domain.

    That is the point. VLAN separation is enforced at layer 2, below IP, so it cannot be bypassed by reconfiguring a host.
  ]

  #labstep[Part B · Three port types]

  #utptable[
    #tabularx(
      columns: (13%, 1fr, 1fr),
      styles: (navy-bold,),
      header: ([Port type], [Incoming untagged frame], [Outgoing frame]),
      [Access], [Tagged with the port’s PVID], [Tag removed],
      [Trunk], [Tagged with PVID], [Tagged, unless the VLAN is the native VLAN],
      [Hybrid], [Tagged with PVID], [Tagged #emph[or] untagged, configured per VLAN],
    )
  ]

  #note[
    Every port has a #term[PVID] --- the VLAN assigned to arriving untagged frames. For an access port the PVID is simply its VLAN.

    The distinction that matters: access and trunk ports decide tagging by #emph[role]; a hybrid port decides per VLAN. That is what lets a hybrid port send VLAN 10 untagged to a PC while sending VLAN 20 tagged to a phone on the same cable.
  ]

  #labstep[Part C · Create VLANs and assign access ports]

  #include "visuals/08-trace.typ"

  Check the host address, access-port VLAN and trunk allow list as three separate checkpoints. Do not add gateways simply to make every ping succeed: isolation is an intended result of this lab’s topology.

  #include "visuals/08-worked-case.typ"

  ```terminal
  system-view
  vlan batch 10 20 30

  interface GigabitEthernet 0/0/1
   port link-type access
   port default vlan 10
  quit

  interface GigabitEthernet 0/0/2
   port link-type access
   port default vlan 20
  quit
  ```

  #labnext[the same VLANs exist on both switches.]

  #labstep[Part D · Carry VLANs between switches]

  An access port carries one VLAN. Connecting two switches that share three VLANs would need three cables --- unless the link is a trunk.

  ```terminal
  interface Eth-Trunk 1
   port link-type trunk
   port trunk allow-pass vlan 10 20 30
  quit
  ```

  #warning[
    `port trunk allow-pass vlan 10 20 30` does not #emph[add] to the allowed list on every VRP version --- on some it replaces it. Always confirm with `display port vlan` rather than assuming your second command extended the first.

    And note that VLAN 1 is allowed by default. Leaving it there is a common audit finding, since it carries management traffic across a link that may not need it.
  ]

  #labstep[Part E · The native VLAN trap]

  #note[
    A trunk sends one VLAN untagged: the #term[native VLAN], which is the trunk port’s PVID and defaults to VLAN 1.

    If the two ends of a trunk disagree about the native VLAN, traffic leaks silently between them. Switch A sends VLAN 1 untagged; switch B receives an untagged frame and assigns it to #emph[its] native VLAN, say VLAN 99. Two supposedly separate VLANs are now joined, with no error message anywhere.

    Set the native VLAN explicitly and identically on both ends, and never use a VLAN that carries user data.
  ]

  ```terminal
  interface Eth-Trunk 1
   port trunk pvid vlan 999
   port trunk allow-pass vlan 10 20 30
  quit
  ```

  #labnext[the trunk allows the required VLANs and both ends have the same native VLAN, with no user data on that VLAN.]

  #labstep[Part F · Hybrid ports]

  ```terminal
  interface GigabitEthernet 0/0/5
   port link-type hybrid
   port hybrid pvid vlan 10
   port hybrid untagged vlan 10
   port hybrid tagged vlan 20
  quit
  ```

  A PC sending untagged frames lands in VLAN 10 and receives VLAN 10 untagged. A device that understands tags can also use VLAN 20 on the same port.

  Demonstrate one tagged and one untagged VLAN on the hybrid port.

  #labstep[Part G · Verify]

  #utptable[
    #tabularx(
      columns: (40%, 1fr),
      styles: ((font: "Source Code Pro", size: 0.88em),),
      header: ([Command], [Shows]),
      [display vlan], [Every VLAN and its member ports],
      [display port vlan], [Each port’s type, PVID, and allowed VLANs],
      [display vlan 10 verbose], [Which ports carry VLAN 10, tagged or untagged],
      [display mac-address vlan 10], [Which hosts have been learned in that VLAN],
    )
  ]

  Then test: hosts in VLAN 10 must ping each other across both switches, and must fail to reach VLAN 20 even in the same subnet.

  #tip[
    #strong[Same VLAN, same switch, ping fails.] Check both ports are access ports in that VLAN with `display port vlan`.

    #strong[Same VLAN, different switches, ping fails.] The trunk is not allowing that VLAN, or the VLAN does not exist on the second switch. It must be created on both.

    #strong[Different VLANs can reach each other.] Native VLAN mismatch on the trunk --- the leak described in Part E.

    #strong[Trunk works for some VLANs only.] `allow-pass` replaced rather than extended the list.
  ]

  #exercises[
    Set the native VLAN to 10 on one switch and 20 on the other, then ping between VLANs. It will work --- which is a security failure, not a success.

    Capture it in Wireshark and explain which frames carry a tag and which do not. Then fix it and confirm the isolation returns.
  ]
]

#include "visuals/08-vlan-chapter.typ"

#labstep[Explain and extend]

Record same-VLAN and cross-VLAN tests. Remove VLAN 10 from the lab trunk’s allowed list, predict the affected pair, test it and restore the working configuration.

Record a successful same-VLAN ping across the trunk and a failed cross-VLAN ping before changing the allowed list.
