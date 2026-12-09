#import "/.shared/typst/utp.typ": *
#unit("labs", "07-lacp")

#labsection(7, label: <sec:lab07-lacp>)[Link aggregation: several cables, one link]

#labproject[Bundle physical links, then make the bundle negotiate][
  #strong[Read.] Chapter~#ref(<ch:lacp>)

  Compare manual aggregation with LACP and show what happens when one member fails.

  #include "visuals/07-flow.typ"

  #labstep[Worked example · Two switches with two LACP members]
  #labsetup[Use fresh eNSP devices with classic VRP. Match interfaces with `display interface brief`. Apply each block to its named device and answer its prompts before moving on.]

  Use default Layer-2 member ports in this isolated topology. Configure both switches before attaching both parallel cables.

  #labstep[Configure S1]

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab07-01.txt", lang: "terminal")

  #labstep[Configure S2]

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab07-02.txt", lang: "terminal")

  Connect GE0/0/1 to GE0/0/1 and GE0/0/2 to GE0/0/2.

  #labnext[`display eth-trunk 1` shows the selected members.]

  Shut one member locally, repeat the management-IP ping, and restore the link with `undo shutdown`.

  #labstep[Part A · Two problems, one solution]

  Aggregation solves bandwidth and redundancy together. Four gigabit links behave as one four-gigabit link, and losing one degrades capacity instead of connectivity.

  #note[
    Aggregation also solves a problem you would otherwise create. Connect two switches with four parallel cables and no aggregation, and you have built four loops --- spanning tree will block three of them, leaving you exactly where you started with three cables wasted.

    An Eth-Trunk presents the bundle to spanning tree as a single logical interface, so all four links forward.
  ]

  #labstep[Part B · Traffic does not split evenly]

  #warning[
    A four-link trunk does not give one flow four times the bandwidth.

    The switch hashes header fields --- source and destination MAC, IP, or port depending on configuration --- and every frame in a given conversation lands on the same physical link. This is deliberate: splitting a flow across links would reorder packets and hurt TCP badly.

    So a single large file transfer uses one link. Aggregation increases #emph[aggregate] capacity across many flows, not the speed of any one of them. Expect uneven utilisation, and choose a hash that matches your traffic --- MAC-based hashing is useless behind a router, where every frame carries the same router MAC.
  ]

  #labstep[Part C · Manual mode]

  #include "visuals/07-trace.typ"

  Configure the aggregate before bringing up both parallel cables. The logical interface represents the bundle, while member status reports usable physical links. A single ping flow demonstrates connectivity and failover, not aggregate bandwidth.

  #include "visuals/07-worked-case.typ"

  ```terminal
  system-view
  interface Eth-Trunk 1
   mode manual load-balance
  quit

  interface GigabitEthernet 0/0/1
   eth-trunk 1
  quit
  interface GigabitEthernet 0/0/2
   eth-trunk 1
  quit
  ```

  Configure the matching bundle on the far switch, then verify:

  ```terminal
  <SW1> display eth-trunk 1
  ```

  Keep the manual-mode output. Use the same mode at both ends.

  #labstep[Part D · Why manual mode is dangerous]

  Manual mode forwards on every member port unconditionally. It never checks that the far end agrees.

  #note[
    Miscable one member --- into the wrong switch, or the wrong port --- and manual mode forwards over it anyway. The result is a forwarding loop that spanning tree cannot see, because the trunk hides its members from STP.

    That is a broadcast storm, and it takes the segment down. It is the single best argument for LACP.
  ]

  #labstep[Part E · Static LACP mode]

  ```terminal
  interface Eth-Trunk 1
   undo mode manual load-balance
   mode lacp-static
  quit
  ```

  Now each end sends LACP protocol frames announcing its system ID, port priorities, and key. A member joins the bundle only when both ends agree it should. Miscabling produces a port that stays out of the bundle --- a fault that is visible, contained, and safe.

  Keep the LACP output separately from the manual-mode run.

  #labstep[Part F · Priorities decide the active links]

  LACP allows more member ports than active links. The rest wait as backups.

  ```terminal
  lacp priority 100                    # system priority; lower wins
  interface Eth-Trunk 1
   max active-linknumber 2
  quit

  interface GigabitEthernet 0/0/1
   lacp priority 100                   # port priority; lower is preferred
  quit
  ```

  #note[
    Two priorities, two different jobs.

    #strong[System priority] decides which switch is in charge of selecting active links. Lower wins; ties break on system MAC. Only one end gets to choose, otherwise the two could disagree.

    #strong[Port priority] is then used by that switch to rank candidate ports. Lower is preferred.

    Setting port priorities on the switch that lost the system-priority election has no effect --- a result students often mistake for a broken configuration.
  ]

  Verify which end is deciding, and which ports are selected:

  ```terminal
  <SW1> display eth-trunk 1
  <SW1> display lacp statistics eth-trunk 1
  ```

  #tip[
    #strong[Trunk stays down.] Member ports differ in speed or duplex. All members must match.

    #strong[Members configured but not selected.] Mode mismatch --- one end manual, the other LACP. Both ends must run the same mode.

    #strong[One port never becomes active.] Expected if `max active-linknumber` is lower than the member count. Confirm it is a backup, not a fault.

    #strong[Port refuses to join.] It probably still carries per-interface configuration. Ports must be cleared before being added to a trunk.
  ]

  #exercises[
    With the trunk up, shut down one active member and watch `display eth-trunk 1`. Does a backup take over, and how long does it take?

    Then, on the switch that lost the system-priority election, change a port priority and confirm nothing happens. Explain why in one sentence.
  ]
]

#include "visuals/07-lacp-chapter.typ"

#labnext[the selected-member count agrees with `max active-linknumber` and you can identify the deciding switch from its system priority.]

#labstep[Explain and extend]

Capture active members, remove one member link and repeat connectivity tests. Explain which evidence demonstrates redundancy and which additional traffic test would be needed to study load distribution.

Time the failover to a backup member.
