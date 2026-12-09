#import "/.shared/typst/utp.typ": *
#unit("chapters", "07-dhcp")

= DHCP Address Allocation <ch:dhcp>

#chapterguide[Review interface configuration, subnetting, and reachability.][Build both DHCP pool types and verify leases, exclusions, and DNS settings.]

== What DHCP automates

Dynamic Host Configuration Protocol (DHCP) assigns clients an IP address and options such as a subnet mask, gateway, and DNS server. It improves consistency and reduces manual administration.

=== The four-message exchange

#conceptfig([The address becomes usable after the ACK.], [Follow the four messages from first broadcast to confirmed lease.], label: <fig:dora>)[
  #canvas({
    seqactor("c", 0, [Client (S1)], ..host)
    seqactor("s", 7.6, [Server (R1)], ..server)
    seqlife("c", -4.5)
    seqlife("s", -4.5)
    seqmsg("c", "s", -0.85, [#strong[D]iscover], "arrow")
    node((8.0, -0.85), [Find a server], font: font("small", fill: orange), anchor: "west")
    seqmsg("s", "c", -1.75, [#strong[O]ffer], "arrowb")
    node((8.0, -1.75), [Offer `10.0.12.20`], font: font("small", fill: muted), anchor: "west")
    seqmsg("c", "s", -2.65, [#strong[R]equest], "arrow")
    node((8.0, -2.65), [Choose an offer], font: font("small", fill: orange), anchor: "west")
    seqmsg("s", "c", -3.55, [#strong[A]cknowledge], "arrowb")
    node((8.0, -3.55), [Confirm the lease], font: font("small", fill: green), anchor: "west")
    node((-0.35, -0.85), [src 0.0.0.0], font: font("tiny", fill: muted), anchor: "east", align: right)
    node((-0.35, -2.65), [src 0.0.0.0], font: font("tiny", fill: muted), anchor: "east", align: right)
    node((-0.35, -4.05), [now 10.0.12.20], font: font("tiny", fill: green), anchor: "east", align: right)
  })

]

The initial allocation follows #term[DORA]: Discover, Offer, Request, Acknowledge. The unconfigured client broadcasts Discover and its initial Request from `0.0.0.0` to `255.255.255.255`. The Request identifies the server whose offer it accepted, which lets other offering servers withdraw their reservations. Offer and Acknowledge may be unicast or broadcast, depending on the client flags and delivery path. #link("https://www.rfc-editor.org/info/rfc2131/")[RFC 2131]

#note[
  An initial Discover or Request stays within its broadcast domain. Use a relay to reach a server in another subnet. See Section~#ref(<sec:dhcp-relay>).
]

#utpfig([A DHCP server and its clients, from the supplied overview. A client starts without an address and leases one from the server.], label: <fig:dhcp-overview-diagram>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/dhcp-overview-diagram.png", width: 66%, height: 404.7848pt)
]

== The detailed lab topology

R1 and R3 act as DHCP servers; S1 and S2 are clients. The lab compares named global pools with interface-based pools.

#utpfig([The topology of the detailed supplied DHCP lab. R1 and R3 act as DHCP servers; S1 and S2 are clients.], label: <fig:dhcp-topology>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/dhcp-topology.png", width: 82%, height: 404.7848pt)
]

#utptable[
  #tabularx(
    columns: (24%, 1fr),
    styles: (navy-bold,),
    header: ([Mechanism], [How the source configures it]),
    [Global pool], [Define a named `ip pool`, then select it with `dhcp select global`.],
    [Interface-based pool], [Use `dhcp select interface`; configure exclusions, DNS, and lease settings under that interface.],
  )
]

== Step 1: prepare interfaces and isolate the intended path

Configure addressing and disable unused paths before testing, so only the intended DHCP server can respond.

== Step 2: enable DHCP globally on the routers

Enable DHCP globally before configuring pools.

```terminal
[R1] dhcp enable
[R3] dhcp enable
```

== Step 3: create the global address pools

R1 creates `pool1` for `10.0.12.0/24`; R3 creates `pool2` for `10.0.23.0/24`. Each lease lasts 1 day and 12 hours.

```terminal
[R1] ip pool pool1
[R1-ip-pool-pool1] network 10.0.12.0 mask 24
[R1-ip-pool-pool1] gateway-list 10.0.12.1
[R1-ip-pool-pool1] lease day 1 hour 12
[R1] interface GigabitEthernet 0/0/1
[R1-GigabitEthernet0/0/1] dhcp select global

[R3] ip pool pool2
[R3-ip-pool-pool2] network 10.0.23.0 mask 24
[R3-ip-pool-pool2] gateway-list 10.0.23.3
[R3-ip-pool-pool2] lease day 1 hour 12
[R3] interface GigabitEthernet 0/0/2
[R3-GigabitEthernet0/0/2] dhcp select global
```

== Step 4: make the switches DHCP clients

Configure the management interface as a DHCP client.

```terminal
[S1] dhcp enable
[S1] interface Vlanif 1
[S1-Vlanif1] ip address dhcp-alloc
<S1> display ip interface brief
```

Repeat on S2, then inspect the corresponding server pool.

#utptable[
  #tabularx(
    columns: (42%, 1fr),
    styles: ((font: "Source Code Pro", size: 0.88em),),
    header: ([Command], [What it proves]),
    [display ip pool name pool1], [R1 pool settings and allocation counters.],
    [display ip pool name pool2], [R3 pool settings and allocation counters.],
    [display ip interface brief], [Address and state of the switch Vlanif1.],
  )
]

== Step 5: build interface-based address pools

Next, configure DHCP directly under the active routed interfaces.

```terminal
[R1] interface GigabitEthernet 0/0/2
[R1-GigabitEthernet0/0/2] dhcp select interface
[R1-GigabitEthernet0/0/2] dhcp server dns-list 10.0.23.254
[R1-GigabitEthernet0/0/2] dhcp server excluded-ip-address 10.0.23.254
[R1-GigabitEthernet0/0/2] dhcp server lease day 1 hour 12

[R3] interface GigabitEthernet 0/0/1
[R3-GigabitEthernet0/0/1] dhcp select interface
[R3-GigabitEthernet0/0/1] dhcp server dns-list 10.0.12.254
[R3-GigabitEthernet0/0/1] dhcp server excluded-ip-address 10.0.12.254
[R3-GigabitEthernet0/0/1] dhcp server lease day 1 hour 12
```

#note[
  `excluded-ip-address` prevents the DNS server address from being leased to a client.
]

=== What a lease actually does

#conceptfig([A DHCP client tries to renew before the address expires.], [At T1 it contacts the original server. At T2 it broadcasts for any DHCP server.], label: <fig:dhcp-lease>)[
  #canvas({
    connect((0, 0), (11, 0), line-width: 2.1918pt, draw: pale-teal)
    connect((0, 0), (5.5, 0), line-width: 2.1918pt, draw: green)
    connect((5.5, 0), (9.6, 0), line-width: 2.1918pt, draw: orange)
    connect((9.6, 0), (11, 0), line-width: 2.1918pt, draw: red)
    for (x, lab-v, sub, col) in ((0, "0", "lease granted", green), (5.5, "T1", "50% — renew", green), (9.6, "T2", "87.5% — rebind", orange), (11, "expiry", "stop using address", red)) {
      connect((x, -0.18), (x, 0.18), draw: col, line-width: widths.thick)
      node((x, 0.25), [#lab-v], font: font("script", weight: "bold", fill: col), anchor: "south")
      node((x, -0.25), [#sub], font: font("tiny", fill: muted), anchor: "north", align: center)
    }
    node((2.75, -0.95), [Client uses the address \
   and says nothing.], font: font("tiny", fill: muted), anchor: "north", align: center, text-width: 4.4)
    node((7.5, -0.95), [Unicast renewal to the \
   server that issued it.], font: font("tiny", fill: muted), anchor: "north", align: center, text-width: 3.8)
    node((10.6, -0.95), [Broadcast to #emph[any] \
   server.], font: font("tiny", fill: muted), anchor: "north", align: center, text-width: 3.4)
  })
]

The lab lease is 1 day 12 hours. With the default timers, renewal starts at 50% of the lease and rebinding at 87.5%. If neither succeeds, the client stops using the address when the lease expires.

#note[
  `display ip pool` shows how many addresses are used and how many are
  idle. An exhausted pool and a pool full of stale leases look identical in
  that output, which is why the lease time is a design decision rather than
  a default to leave alone.
]

== Step 6: force a fresh client request

Cycle Vlanif1 to force a fresh request from the interface-based pool.

```terminal
[S2] interface Vlanif 1
[S2-Vlanif1] shutdown
[S2-Vlanif1] undo shutdown

[R1] interface GigabitEthernet 0/0/2
[R1-GigabitEthernet0/0/2] undo shutdown
```

Repeat for S1 and R3 on the other subnet.

#checklist[
  Success requires a client address from the expected subnet and a matching used lease in the server pool.
]

== DHCP relay: reaching a server on another segment <sec:dhcp-relay>

#conceptfig([The relay tells the server which subnet needs an address.], [The server selects the client pool using the relay address `192.168.3.1`.], label: <fig:dhcp-relay>)[
  #canvas({
    let ml = (font: font("script", fill: ink), align: center, inner-sep: 1.4944pt)
    node((0, 0), [Client], name: "c", ..host)
    node(right-of("c", 2.6), [Relay], name: "r", ..router)
    node(right-of("r", 3), [Server], name: "s", ..router)
    connect("c", "r", ..flowarrow, draw: orange)
    node(along("c", "r", t: 50%), [#strong[Broadcast]], ..ml, text-width: 2.3, anchor: "south")
    connect("r", "s", ..flowarrow, draw: green)
    node(along("r", "s", t: 50%), [#strong[Unicast] \ `giaddr` set], ..ml, text-width: 2.6, anchor: "south")
    node(below-of("c", 0.35), [192.168.3.0/24], font: font("script", fill: muted))
    node(below-of("r", 0.35), [192.168.3.1], font: font("script", fill: muted))
    node(below-of("s", 0.35), [different segment], font: font("script", fill: muted))
  })
]

When a central DHCP server is on a different segment, the router receives the broadcast as a #term[relay agent]. It sends the request to the configured server as unicast and puts the receiving interface address in the DHCP gateway address field, `giaddr`. The server uses that address to choose a pool and sends its reply through the relay. The relay delivers the reply on the client's segment. #link("https://www.rfc-editor.org/info/rfc2131/")[RFC 2131]

```terminal
[R1] dhcp enable
[R1] interface GigabitEthernet 0/0/2
[R1-GigabitEthernet0/0/2] ip address 192.168.3.1 24
[R1-GigabitEthernet0/0/2] dhcp select relay
[R1-GigabitEthernet0/0/2] dhcp relay server-ip 10.0.12.1
```

#warning[
  The relay must still be able to reach the server by ordinary routing, and the server needs a #emph[return] route to the client subnet. A relay that is configured correctly but has no return path produces the same silent symptom as no relay at all: the client waits and eventually gives up.
]

== Troubleshooting DHCP

#utpsteps[
  + Confirm the server-side routed interface is up and has the intended subnet address.
  + Confirm `dhcp enable` is present on the router.
  + For a global pool, verify the pool network/gateway and `dhcp select global` on the correct interface.
  + For an interface pool, verify `dhcp select interface` plus any excluded/DNS/lease settings.
  + Confirm the client has DHCP enabled and uses `ip address dhcp-alloc` on Vlanif1.
  + Cycle the client interface if the exercise requires a new lease, then inspect the client and pool state again.
]
