#import "/.shared/typst/utp.typ": *
#unit("chapters", "05-ospf")

= Dynamic Routing with OSPF <ch:ospf>

#chapterguide[Review static routes, interface addressing, and ping.][Configure area~0 and verify router IDs, OSPF neighbors, and learned routes.]

== Where OSPF fits among routing approaches

OSPF is a dynamic, interior, link-state routing protocol. Instead of configuring every destination and next hop, routers form neighbor relationships and exchange topology information.

#utpfig([The routing-protocol classification shown in the supplied Lab~4 slide. OSPF is a dynamic, interior, link-state protocol.], label: <fig:routing-protocols-map>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/routing-protocols-map.png", width: 88%, height: 404.7848pt)
]

== Why dynamic routing is useful

Dynamic routing reduces manual maintenance and adapts to topology changes. OSPF uses a hierarchy centered on #term[area 0]; this exercise places every participating interface in that single area.

=== What changes compared with Chapter~@ch:static-routing

#conceptfig([One topology map. A route from each router.], [All three routers learn the same links. The route to R3's loopback depends on where the calculation starts.], label: <fig:ospf-lsdb>)[
  #canvas({
    let panel = (..utpbox, min-width: 3.72, min-height: 1.15, font: font("small", fill: navy))
    let flood = (draw: teal, line-width: widths.thick, start: arrow-tip("to", line: widths.thick), end: arrow-tip("to", line: widths.thick))
    for (i, (label, path)) in (([R2], [via R1]), ([R1], [via R3]), ([R3], [directly connected])).enumerate() {
      let id = str(i)
      let r = "router-" + id
      let map = "map-" + id
      let route = "route-" + id
      let x = i * 4.75
      node((x, 0), label, name: r, ..router)
      node((x, -1.62), [#strong[Area map] \ R2 — R1 — R3], name: map, ..panel)
      node((x, -3.37), [#strong[R3 loopback route] \ #path], name: route, ..panel, draw: teal, fill: pale-teal)
      connect(r, map, ..utparrow)
      connect(map, route, ..utparrow)
      if i > 0 {
        let previous = "router-" + str(i - 1)
        connect(previous, r, ..flood)
        node(along(previous, r, t: 50%), [share link updates], ..netlabel, anchor: "south")
      }
    }
  })
]

In the static lab you entered both a forward route and a return route, followed
by backup paths. With OSPF you configure which local interfaces participate.
Routers flood link-state advertisements within the area until their topology
maps agree. Each router then runs Dijkstra's shortest-path algorithm with
itself as the starting point and installs its own next hops. #link("https://www.rfc-editor.org/rfc/rfc2328")[OSPFv2 specification]

#note[
  A static route names a destination and next hop. OSPF shares the links and
  their costs. After a link fails, participating routers learn the updated map
  and recompute their paths.
]

== Single-area OSPF topology

#conceptfig([R1 connects both neighbours in area 0.], [Each physical link has its own subnet. Loopbacks give the routers stable addresses to advertise.], label: <fig:ospf-topology>)[
  #canvas({
    node((0, 0), [R2], name: "r2", ..router)
    node((6, 0), [R1], name: "r1", ..router)
    node((12, 0), [R3], name: "r3", ..router)
    connect("r2", "r1", draw: blue, line-width: widths.thick)
    connect("r1", "r3", draw: blue, line-width: widths.thick)
    node((3, 0.18), [`10.0.12.0/24`], ..netlabel, anchor: "south")
    node((9, 0.18), [`10.0.13.0/24`], ..netlabel, anchor: "south")
    node((1.40, -0.17), [`G0/0/1 .2`], ..netlabel, anchor: "north")
    node((4.60, -0.17), [`G0/0/1 .1`], ..netlabel, anchor: "north")
    node((7.40, -0.17), [`G0/0/0 .1`], ..netlabel, anchor: "north")
    node((10.60, -0.17), [`G0/0/0 .3`], ..netlabel, anchor: "north")
    let lo = (..utpbox, font: font("script", fill: navy), min-width: 2.8, min-height: 1.0)
    node((0, -1.7), [`Lo0` `10.0.2.2/24`], name: "lo2", ..lo)
    node((6, -1.7), [`Lo0` `10.0.1.1/24`], name: "lo1", ..lo)
    node((12, -1.7), [`Lo0` `10.0.3.3/24` \ `Lo2` `172.16.0.1/24`], name: "lo3", ..lo)
    for (a, b) in (("r2", "lo2"), ("r1", "lo1"), ("r3", "lo3")) {
      connect(a, b, draw: muted, dash: "dashed")
    }
  })
]

== Router IDs and OSPF process 1

Each OSPF process receives a unique router ID matching the router’s loopback address.

```terminal
[R1] ospf 1 router-id 10.0.1.1
[R1-ospf-1] area 0
[R1-ospf-1-area-0.0.0.0] network 10.0.1.0 0.0.0.255
[R1-ospf-1-area-0.0.0.0] network 10.0.13.0 0.0.0.255
[R1-ospf-1-area-0.0.0.0] network 10.0.12.0 0.0.0.255

[R2] ospf 1 router-id 10.0.2.2
[R2-ospf-1] area 0
[R2-ospf-1-area-0.0.0.0] network 10.0.2.0 0.0.0.255
[R2-ospf-1-area-0.0.0.0] network 10.0.12.0 0.0.0.255
```

R3 follows the same pattern for the networks connected to it.

#note[
  The `network` statements select local interfaces for OSPF. An unmatched interface does not participate or advertise its connected network through that process.
]

== How a wildcard mask selects interfaces

#conceptfig([Match the first three octets.], [With wildcard `0.0.0.255`, `10.0.12.2` matches `10.0.12.0` because the last octet is ignored.], label: <fig:ospf-wildcard>)[
  #canvas({
    let cell = (min-width: 1.65, min-height: 0.52, font: font("script", family: "mono", fill: navy))
    let label = (font: font("small", weight: "bold", fill: navy), anchor: "east")
    node((-1.25, 1.5), [Base address], ..label)
    node((-1.25, 0.75), [Wildcard], ..label)
    node((-1.25, 0), [Local interface], ..label)
    for (index, (address, mask, octet)) in (([10], [0], [10]), ([0], [0], [0]), ([12], [0], [12]), ([0], [255], [2])).enumerate() {
      let x = index * 2.0
      let last = index == 3
      let style = if last { hdro } else { hdrg }
      node((x, 1.5), address, ..style, ..cell)
      node((x, 0.75), mask, ..style, ..cell)
      node((x, 0), octet, ..style, ..cell)
      node((x, -0.55), if last { [Ignore] } else { [Match] }, ..netlabel)
    }
  })
]

Each zero bit in the wildcard mask requires the matching address bit to agree.
Each one bit ignores that address bit. Decimal `0` has eight zero bits, while
`255` has eight one bits. The wildcard `0.0.0.255` therefore selects the local
interface addresses in the corresponding `x.x.x.0/24` network. For the example,
an interface at `10.0.13.2` would fail because the third octet differs.

== Verify convergence

After configuration, do not jump directly to ping. First verify the control plane.

```terminal
<R1> display ip routing-table
<R1> display ospf peer
<R1> display ospf peer brief
```

The detailed output includes neighbor ID, address, state, priority, DR/BDR data, timers, and uptime; the brief form shows only the essentials.

#vrpbox[\<R1\> display ospf peer brief][
  #vrp(
    (raw("         OSPF Process 1 with Router ID 10.0.1.1"),),
    (raw("                  Peer Statistic Information"),),
    (raw(" ----------------------------------------------------------------------------"),),
    (raw(" Area Id         Interface                     Neighbor id       State"),),
    (raw(" 0.0.0.0         GigabitEthernet0/0/0          10.0.2.2          "), [#higreen[Full]]),
    (raw(" 0.0.0.0         GigabitEthernet0/0/1          10.0.3.3          "), [#higreen[Full]]),
    (raw(" ----------------------------------------------------------------------------"),),
  )
]

#vrpread[one line per adjacency, and both say `Full`. A neighbour that never appears at all is a different fault from one that appears stuck in another state --- the first is a hello problem, the second is in #figref(<fig:ospf-states>).]

Once the adjacencies are up, the routes they produced are worth seeing
separately from the connected ones.

#vrpbox[\<R1\> display ip routing-table protocol ospf][
  #vrp(
    (raw("Public routing table : OSPF"),),
    (raw("         Destinations : 3         Routes : 3"),),
    (),
    (raw("OSPF routing table status : <Active>"),),
    (raw("         Destinations : 3         Routes : 3"),),
    (),
    (raw("Destination/Mask    Proto  "), [#hi[Pre]], raw("  "), [#hi[Cost]], raw("  Flags NextHop         Interface")),
    (raw("      10.0.2.0/24   OSPF   "), [#hi[10]], raw("   "), [#hi[2]], raw("       D   10.0.12.2       GigabitEthernet0/0/0")),
    (raw("      10.0.3.0/24   OSPF   "), [#hi[10]], raw("   "), [#hi[2]], raw("       D   10.0.13.3       GigabitEthernet0/0/1")),
    (raw("     10.0.23.0/24   OSPF   "), [#hi[10]], raw("   "), [#hi[2]], raw("       D   10.0.12.2       GigabitEthernet0/0/0")),
  )
]

#vrpread[For the same prefix, `Pre 10` wins over a default static preference of 60. `Cost` is derived from interface bandwidth rather than hop count, as shown in #figref(<fig:ospf-cost>).]

=== Reading the neighbour state as a diagnosis

`Full` means the expected adjacency has synchronized. A neighbour can pass
through the earlier states normally. A state that persists tells you which
step to check with `display ospf peer brief`. On a broadcast segment, two
routers that are neither the designated router nor its backup can remain
at `2-Way`.

#utpfig([The common adjacency states and the evidence to check when progress stalls.], label: <fig:ospf-states>)[
  #canvas({
    node((0, 0), [Down], name: "d", ..statebad, min-width: 2.2)
    node((0, -1.15), [Init], name: "i", ..statewait, min-width: 2.2)
    node((0, -2.3), [2-Way], name: "t", ..statewait, min-width: 2.2)
    node((0, -3.45), [ExStart], name: "e", ..statewait, min-width: 2.2)
    node((0, -4.6), [Exchange], name: "x", ..statewait, min-width: 2.2)
    node((0, -5.75), [Loading], name: "l", ..statewait, min-width: 2.2)
    node((0, -6.9), [Full], name: "f", ..stategood, min-width: 2.2)
    for (a, b, lab-v) in (("d", "i", "hello received"), ("i", "t", "seen in peer's hello"), ("t", "e", "adjacency needed"), ("e", "x", "DBD exchange"), ("x", "l", "request missing LSAs"), ("l", "f", "LSAs installed")) {
      connect(a, b, ..stedge)
      node(along(a, b, t: 50%), [#lab-v], ..stlabel, xshift: 0.5mm, anchor: "west")
    }
    node((3.9, 0), [No hello has arrived. Check cabling, interface state, and whether OSPF is enabled on the interface at all.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: red)
    node((3.9, -1.15), [#strong[One-way communication.] You receive the peer's Hello, but it does not list your router ID. Compare subnet masks on both ends.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: red)
    node((3.9, -2.3), [#strong[Not necessarily a fault.] On a broadcast segment, routers that are neither DR nor BDR stay here on purpose.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: ink)
    node((3.9, -3.45), [Master and slave are being decided.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: muted)
    node((3.9, -4.6), [#strong[Check for an MTU mismatch.] Compare `display interface` on both sides.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: red)
    node((3.9, -5.75), [Databases are being brought into line.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: muted)
    node((3.9, -6.9), [#strong[Adjacency complete.] The routers have synchronized their link-state databases.], anchor: "west", font: font("script"), align: left, text-width: 7.4, text: green)
  })
]

#warning[
  Neighbours also refuse to form when the hello or dead intervals differ,
  when the area IDs differ, or when authentication is set on one side
  only. None of these produce an error message; they produce a neighbour
  that never appears.
]

=== Why the cost column changes the answer

#conceptfig([Add the link costs. Pick the lowest total.], [R1 uses R2 to reach R3. Two links costing 1 each beat the direct link costing 1562.], label: <fig:ospf-cost>)[
  #canvas({
    node((0, 0), [R1], name: "r1", ..router)
    node((3.2, 1.2), [R2], name: "r2", ..router)
    node((6.4, 0), [R3], name: "r3", ..router)
    connect("r1", "r2", ..activepath)
    node(along("r1", "r2", t: 50%), [cost 1], ..costlabel, anchor: "south")
    connect("r2", "r3", ..activepath)
    node(along("r2", "r3", t: 50%), [cost 1], ..costlabel, anchor: "south")
    connect("r1", "r3", ..netlink)
    node(along("r1", "r3", t: 50%), [cost 1562], ..costlabel, anchor: "north")
    node(above-of("r2", 0.1), [GE, 1000 Mbit/s], ..netlabel)
    node(below-of(("r1", 50%, "r3"), 0.5), [Serial, 64 kbit/s], ..netlabel)
    node((7.3, 0.35), [#text(fill: green)[#strong[Via R2: 1 + 1 = 2]]  (chosen) \ #v(1.9925pt)
   #text(fill: muted)[#strong[Direct: 1562]]  (higher cost)], anchor: "west", font: font("small"), align: left)
  })
]

In the lab's Huawei example, the reference bandwidth is 100 Mbit/s. The
gigabit interfaces cost 1 each and the 64 kbit/s serial interface costs 1562.
OSPF compares the sum of the outgoing interface costs along each path. A
hop-count protocol such as RIP would prefer the single serial hop in this
example, regardless of its lower bandwidth.

#checklist[
  Require three checks: the expected neighbor is #strong[Full], remote networks appear as OSPF routes, and ping succeeds.
]

== Connectivity test

The lab pings from R2 to R1 and R3’s loopback `10.0.3.3`, confirming that OSPF learned the remote paths.

== Troubleshooting OSPF in the order the evidence suggests

#utpsteps[
  + Confirm interface IP addresses and physical/protocol state.
  + Confirm each required network is matched by the OSPF configuration in area 0.
  + Use `display ospf peer brief`. If the expected neighbor is absent or not Full, solve the adjacency problem before studying remote routes.
  + Use `display ip routing-table` and locate the OSPF-learned destination.
  + Only then use ping to verify the data path.
]

#warning[
  A missing route may reflect a failed adjacency. Do not mask the fault with a static route; inspect the interface and OSPF configuration.
]
