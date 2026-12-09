#import "/.shared/typst/utp.typ": *
#unit("chapters", "08-lacp")

= Ethernet Link Aggregation and LACP <ch:lacp>

#chapterguide[Review switch CLI navigation and Ethernet configuration.][Build an Eth-Trunk and compare manual aggregation with LACP member selection.]

== Why aggregate Ethernet links?

Link aggregation combines physical Ethernet links into one logical connection. LACP coordinates membership and reacts to member failure or recovery.

#utpfig([Link aggregation between a switch and a server: several physical links act as one logical connection.], label: <fig:lacp-switch-server>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/lacp-switch-server.png", width: 86%, height: 404.7848pt)
]

#utpfig([Two physical links presented as one logical link between two switches.], label: <fig:lacp-switch-switch>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/lacp-switch-switch.png", width: 82%, height: 303.5886pt)
]

#note[
  An Eth-Trunk is the logical bundle; its physical interfaces are members. LACP coordinates the active set between peers.
]

=== How flows share a bundle

#conceptfig([One flow uses one member link.], [Flows A and C share the first link. Flows B and D share the second.], label: <fig:lacp-hash>)[
  #canvas({
    node((0, 0), [S1], name: "s1", ..switch, min-width: 1.5, min-height: 2.4)
    node((7.4, 0), [S2], name: "s2", ..switch, min-width: 1.5, min-height: 2.4)
    connect((0.78, 0.45), (6.6, 0.45), line-width: 1.9925pt, draw: blue)
    connect((0.78, -0.45), (6.6, -0.45), line-width: 1.9925pt, draw: teal)
    node((3.7, 0.75), [Flows A and C • G0/0/9 • 1 Gbit/s], font: font("small", weight: "bold", fill: blue))
    node((3.7, -0.75), [Flows B and D • G0/0/10 • 1 Gbit/s], font: font("small", weight: "bold", fill: teal))
  })
]

The bundle can carry traffic on both members at the same time. The lab's load-balancing policy hashes source and destination IP addresses to choose a link and keeps each conversation on that member while membership is stable. This preserves frame order. An isolated file transfer or a bandwidth test that uses one flow remains limited to the speed of that member, even when the other member is idle.

== Priority concepts used by the source

The lab uses two priorities; for both, #strong[smaller values have higher priority].

#utptable[
  #tabularx(
    columns: (35%, 1fr),
    styles: (navy-bold,),
    header: ([Priority], [Role in the lab]),
    [LACP system priority], [Helps select the device that controls active-link selection.],
    [LACP interface priority], [Ranks candidate member interfaces.],
  )
]

== Lab topology

S1 and S2 are connected using two member links, `G0/0/9` and `G0/0/10`. The bundle is represented as `Eth-Trunk 1`.

#utpfig([The Ethernet link-aggregation topology from the supplied Lab~7 slide. S1 and S2 join over `G0/0/9` and `G0/0/10`, bundled as `Eth-Trunk 1`.], label: <fig:lacp-topology>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/lacp-topology.png", width: 76%, height: 404.7848pt)
]

== Prepare the physical interfaces

The exercise disables auto-negotiation and sets both member links to 100 Mbit/s on each switch.

```terminal
[S1] interface GigabitEthernet 0/0/9
[S1-GigabitEthernet0/0/9] undo negotiation auto
[S1-GigabitEthernet0/0/9] speed 100
[S1] interface GigabitEthernet 0/0/10
[S1-GigabitEthernet0/0/10] undo negotiation auto
[S1-GigabitEthernet0/0/10] speed 100
```

Configure S2 identically, then verify both interfaces with `display interface`.

== Manual link aggregation

First create Eth-Trunk 1 and add both interfaces manually.

```terminal
[S1] interface Eth-Trunk 1
[S1-Eth-Trunk1] quit
[S1] interface GigabitEthernet 0/0/9
[S1-GigabitEthernet0/0/9] eth-trunk 1
[S1] interface GigabitEthernet 0/0/10
[S1-GigabitEthernet0/0/10] eth-trunk 1
```

Repeat on S2.

== Rebuild the bundle in static LACP mode

Remove the manual memberships with `undo eth-trunk`, then rebuild the trunk in LACP mode.

```terminal
[S1] interface Eth-Trunk 1
[S1-Eth-Trunk1] mode lacp
[S1] interface GigabitEthernet 0/0/9
[S1-GigabitEthernet0/0/9] eth-trunk 1
[S1] interface GigabitEthernet 0/0/10
[S1-GigabitEthernet0/0/10] eth-trunk 1
```

Repeat on S2.

== Manipulate LACP priorities

Set S1’s system and member-interface priorities to 100.

```terminal
[S1] lacp priority 100
[S1] interface GigabitEthernet 0/0/9
[S1-GigabitEthernet0/0/9] lacp priority 100
[S1] interface GigabitEthernet 0/0/10
[S1-GigabitEthernet0/0/10] lacp priority 100
```

=== How the two priorities combine

#conceptfig([System priority picks the switch. Port priority ranks its links.], [S1 controls this example. With a two-member active limit, the first two ports are selected.], label: <fig:lacp-election>)[
  #canvas({
    node((-0.4, 1.6), [#strong[1\.] Which switch decides?], font: font("script", weight: "bold", fill: navy), anchor: "west")
    node((0.6, 0.55), [S1], name: "a", ..switch, min-width: 1.7, fill: pale-teal, draw: green, line-width: 0.9963pt)
    node((4, 0.55), [S2], name: "b", ..switch, min-width: 1.7)
    node(below-of("a", 0.1), [system priority #strong[100] \
   lower --- S1 wins], font: font("tiny", fill: green), align: center)
    node(below-of("b", 0.1), [system priority #strong[32768] \
   default], font: font("tiny", fill: muted), align: center)
    connect("a", "b", ..stedge)
    connect((6, -1.5), (6, 1.8), draw: mix(muted, 35%))
    node((6.5, 1.6), [#strong[2\.] S1 then ranks the links], font: font("script", weight: "bold", fill: navy), anchor: "west")
    node((6.5, 0.75), [G0/0/9   priority 100], ..hdrg, min-width: 3, anchor: "west")
    node((6.5, 0.05), [G0/0/10  priority 100], ..hdrg, min-width: 3, anchor: "west")
    node((6.5, -0.65), [G0/0/11  priority 32768], ..hdrm, min-width: 3, anchor: "west")
    node((9.7, 0.75), [active], font: font("tiny", fill: green), anchor: "west")
    node((9.7, 0.05), [active], font: font("tiny", fill: green), anchor: "west")
    node((9.7, -0.65), [standby], font: font("tiny", fill: muted), anchor: "west")
  })
]

In the lab's priority-based selection, lower values win at both stages. A system tie falls back to the lowest MAC address. A port-priority tie on the selected switch falls back to the lowest port number. Both peers follow the selected switch's ranking, so changing port priorities on the other peer leaves the selection unchanged. #link("https://info.support.huawei.com/info-finder/encyclopedia/en/detail?action=queryEntityDetail&keyword=LACP")[Huawei LACP reference]

== Verify the Eth-Trunk

Eth-Trunk output confirms the mode, member state, and actor/partner information.

#vrpbox[\<S1\> display eth-trunk 1][
  #vrp(
    (raw("Eth-Trunk1's state information is:"),),
    (raw("Local:"),),
    (raw("LAG ID: 1                    WorkingMode: "), [#hi[STATIC]]),
    (raw("Preempt Delay: Disabled      Hash arithmetic: According to SIP-XOR-DIP"),),
    ([#hi[System Priority: 100]], raw("       System ID: 4c1f-cc11-1111")),
    (raw("Least Active-linknumber: 1   Max Active-linknumber: 8"),),
    (raw("Operate status: "), [#higreen[up]], raw("           Number Of Up Port In Trunk: "), [#higreen[2]]),
    (raw("--------------------------------------------------------------------------------"),),
    (raw("ActorPortName          Status    PortType PortPri PortNo PortKey PortState"),),
    (raw("GigabitEthernet0/0/9   "), [#higreen[Selected]], raw("  1GE      "), [#hi[100]], raw("     10     305     10111100")),
    (raw("GigabitEthernet0/0/10  "), [#higreen[Selected]], raw("  1GE      "), [#hi[100]], raw("     11     305     10111100")),
    (),
    (raw("Partner:"),),
    (raw("--------------------------------------------------------------------------------"),),
    (raw("ActorPortName          SysPri  SystemID        PortPri PortNo PortKey PortState"),),
    (raw("GigabitEthernet0/0/9   32768   4c1f-cc22-2222  32768   10     305     10111100"),),
    (raw("GigabitEthernet0/0/10  32768   4c1f-cc22-2222  32768   11     305     10111100"),),
  )
]

#vrpread[`WorkingMode: STATIC` proves LACP is running rather than manual aggregation. `Selected` is the word that matters for each member --- `Unselect` means the port joined the trunk but is not carrying traffic. The `Partner` block shows S2 still at the default 32768, which is why S1 won the election in #figref(<fig:lacp-election>).]

#checklist[
  Confirm that Eth-Trunk 1 exists on both switches, uses LACP, contains G0/0/9 and G0/0/10, and shows the expected selected members.
]

== Troubleshooting order

#utpsteps[
  + Confirm the physical interfaces are up and use compatible speed/negotiation settings.
  + Confirm the same member links are assigned to Eth-Trunk 1 on both switches.
  + Confirm both sides use the same aggregation mode.
  + Inspect LACP system/interface priorities if active-link selection is not what the lab expects.
  + Use Eth-Trunk display output rather than checking only individual interfaces.
]

#warning[
  A physical link may be up but excluded from the bundle when membership or LACP mode differs across peers. Verify the logical trunk on both ends.
]
