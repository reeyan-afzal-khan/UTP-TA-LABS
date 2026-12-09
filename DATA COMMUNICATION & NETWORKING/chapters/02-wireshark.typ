#import "/.shared/typst/utp.typ": *
#unit("chapters", "02-wireshark")

= Packet Sniffing and Wireshark <ch:wireshark>

#chapterguide[Know how hosts, switches, and IP traffic fit together.][Capture a packet and match its list entry to decoded fields and raw bytes.]

== Purpose and core terms

#conceptfig([A capture shows traffic that reaches the selected interface.], [Read the trace from top to bottom to see the order in which packets arrived.], label: <fig:wireshark-sniffing>)[
  #canvas({
    node((-4.6, 0), [Sender], name: "sender", ..host, min-width: 2.1, min-height: 0.85)
    node((0, 0), [Capture interface], name: "capture", ..host, min-width: 3.2, min-height: 0.85)
    node((4.6, 0), [Receiver], name: "receiver", ..host, min-width: 2.1, min-height: 0.85)
    connect("sender", "capture", ..activepath)
    connect("capture", "receiver", ..activepath)
    node((0, -1.7), [#strong[Trace] \ 01 · request \ 02 · reply], name: "trace", ..utpbox,
      text-width: 2.8, align: center, font: font("script", fill: navy))
    connect("capture.south", "trace.north", ..flowarrow)
  })
]

#term[Packet sniffing] observes packets in transit. A #term[trace] lists captured packets in time order. Use #term[Wireshark] to inspect those packets and link them to the action that produced them.

== Where you capture decides what you see

#conceptfig([Capture on the path the frames take.], [The solid teal line marks the PC1–PC2 conversation. The dashed teal arrow shows a copy sent to PC3.], label: <fig:capture-placement>)[
  #include "../figures/capture-placement.typ"
]

A packet capture records frames visible to its interface. A switch sends
known unicast traffic toward the destination port. A capture on an unrelated
port may contain other traffic while showing none of the exchange you want.

#note[
  In eNSP you start Wireshark by right-clicking a specific device
  interface, which puts you in the first case automatically. On real
  hardware you have to arrange the third case deliberately, with a port
  mirror or a network tap.
]

== A traffic trace is evidence, not just a screenshot

#conceptfig([A trace puts requests and replies in time order.], [Look for the packet sent and its matching reply.], label: <fig:wireshark-traffic-trace>)[
  #canvas({
    let packet = (..utpbox, text-width: 5.8, min-height: 0.74, align: left,
      font: font("small", fill: navy))
    node((0, 0.58), [#strong[0.000 s] · A $arrow.r$ B · Echo request], name: "request", ..packet)
    node((0, -0.58), [#strong[0.004 s] · B $arrow.r$ A · Echo reply], name: "reply", ..packet, fill: pale-teal)
    connect("request", "reply", ..flowarrow)
  })
]

Use timestamps and decoded fields to investigate a failed ping, adjacency, or application session.

== The Wireshark workspace

#conceptfig([Read one packet through all three panes.], [The layout varies by version. The list, details, and bytes show the same packet at different levels.], label: <fig:wireshark-ui>)[
  #fitted-image("/DATA COMMUNICATION & NETWORKING/figures/wireshark-ui.png", width: 94%, height: 404.7848pt)
]

#utptable[
  #tabularx(
    columns: (22%, 1fr),
    styles: (navy-bold,),
    header: ([Pane], [What you use it for]),
    [Packet list], [One row per frame, with time, endpoints, protocol, length, and summary.],
    [Packet details], [Decoded protocol layers, addresses, flags, and fields for the selected frame.],
    [Packet bytes], [Raw bytes in hexadecimal and ASCII.],
  )
]

== Capture and display filters

#conceptfig([A capture filter saves less. A display filter shows less.], [Apply a capture filter before recording. Use a display filter on the packets already captured.], label: <fig:wireshark-filter-stages>)[
  #canvas({
    let stage = (..utpbox, text-width: 2.78, min-height: 1.28, align: center, font: font("small", fill: navy))
    for (i, (heading, summary)) in (
      ([Interface], [Frames arrive]),
      ([Capture filter], [Which frames to record]),
      ([Capture file], [Recorded frames]),
      ([Display filter], [Which rows to show]),
    ).enumerate() {
      let name = "step-" + str(i)
      node((i * 3.98, 0), [#strong[ #heading ] \ #summary], name: name,
        ..stage, fill: if i == 1 or i == 3 { pale-teal } else { pale-blue })
      if i > 0 { connect("step-" + str(i - 1), name, ..utparrow) }
    }
  })
]

The expressions use different syntax. To capture only TCP traffic on port 8000,
use the capture filter `tcp port 8000`. To show the same traffic in a saved trace,
use the display filter `tcp.port == 8000`. Clearing the display filter reveals
the other recorded frames. Frames excluded during capture require a new capture.
#link("https://www.wireshark.org/docs/wsug_html_chunked/ChCapCaptureFilterSection.html")[Capture filter reference] ·
#link("https://www.wireshark.org/docs/wsug_html_chunked/ChWorkBuildDisplayFilterSection.html")[Display filter reference]

== A disciplined capture workflow

#utpsteps[
  + Identify the traffic you want to observe and the interface that should carry it.
  + Start packet capture on that interface.
  + Generate a small, known event such as a ping so you have a clear reference point.
  + Find the corresponding packet in the packet list using addresses, protocol, and timing.
  + Expand the relevant protocol layers in Packet Details.
  + Consult Packet Bytes only when byte-level evidence is needed.
  + Stop after collecting enough evidence; small traces are easier to analyze.
]

#example[
  `ping 10.0.13.3` from R1 produces five request/reply pairs. In the
  packet list each pair shares an ICMP identifier and sequence number, and
  the source and destination columns swap between the two rows. Matching
  those two rows is the whole skill: it proves the request left and the
  reply came back.
]

#utpfig([Pair an echo request and reply by their identifier and sequence number. The source and destination addresses swap between the two packets.], label: <fig:icmp-trace>)[
  #canvas({
    seqactor("r1", 0, [R1 (10.0.13.1)], ..host)
    seqactor("r3", 7.2, [R3 (10.0.13.3)], ..server)
    seqlife("r1", -3.3)
    seqlife("r3", -3.3)
    seqmsg("r1", "r3", -0.85, [Echo request  #fsize("tiny")[seq=1]], "arrow")
    seqmsg("r3", "r1", -1.5, [Echo reply  #fsize("tiny")[seq=1]], "arrowb")
    seqmsg("r1", "r3", -2.25, [Echo request  #fsize("tiny")[seq=2]], "arrow")
    seqmsg("r3", "r1", -2.9, [Echo reply  #fsize("tiny")[seq=2]], "arrowb")
    node((7.9, -1.18), [one round trip], font: font("tiny", fill: muted), anchor: "west")
    brace((7.75, -0.8), (7.75, -1.55), amplitude: 2.9888pt, draw: muted)
  })
]

A missing row only tells you what this capture shows. If you see the request
without a reply, check the return path or capture at the receiver to see whether
the request arrived. If you see neither, check the capture interface and filter.

== What to record in a lab submission

A useful screenshot shows the selected packet, relevant decoded fields, and filter expression. Explain what the evidence proves.

#checklist[
  For this lab, convincing evidence is a capture in which you can point to a known traffic event and identify at least the source, destination, protocol, and the relevant request/reply relationship.
]

#warning[
  A capture from the wrong interface, or one buried in unrelated traffic, is poor evidence. Generate controlled traffic and filter by protocol or address.
]
