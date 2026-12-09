#import "/.shared/typst/utp.typ": *
#unit("labs", "01-wireshark-capture")

#labsection(1, label: <sec:lab01-wireshark>)[Capture, filter, and read a live conversation]

#labproject[Turn a packet capture into evidence][
  #strong[Read.] Chapter~#ref(<ch:wireshark>)

  Capture a local exchange and use specific packets to answer one question.

  #include "visuals/01-flow.typ"

  #labstep[Worked example · One host, two terminals, one capture]

  #warning[Capture only on an authorised interface. Use your own loopback, your lab segment, or the eNSP simulation.]

  #labsetup[Run the Lab~1 smoke test in `setup_lab/README.md`. Open two terminals in this course folder and start a Wireshark capture on the loopback interface.]

  #labstep[Start the HTTP server]

  Start the server in terminal A and keep it running during the request.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab01-01.txt", lang: "terminal")

  On macOS or Linux, use `python3` in place of `python`. On Windows, use `py -3` if you installed the Python launcher instead of adding `python` to PATH.

  #labstep[Request the page]

  In terminal B, request the page. Use `curl.exe` on Windows and `curl` on macOS or Linux.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab01-02.txt", lang: "terminal")

  #labstep[Filter the conversation]

  Apply this in Wireshark after the request. Locate SYN, SYN/ACK, ACK, the GET request and the response. If the payload is shown as TCP, use #strong[Analyze $arrow.r$ Decode As] and select HTTP for the server port. Stop the server with Ctrl+C.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab01-03.txt", lang: "terminal")

  Save the raw capture as a `.pcapng`.

  #labnext[you find `200 OK` and *Loopback request received* in the saved `.pcapng`.]

  Loopback has no physical Ethernet hop. Use the LAN exercise to see ARP.

  #labstep[Part A · Ask the question first]

  Before recording, write the question the capture should answer. For example:

  - Did the DNS lookup for `example.com` succeed, and how long did it take?
  - Did the TCP handshake complete, or was it reset?
  - Which host sent the first packet of this conversation?

  #note[
    A capture filter decides what is #emph[recorded]. A display filter decides what is #emph[shown]. They use different syntaxes, and confusing them is the most common source of an empty result window.

    Capture filter (BPF): `tcp port 80` \

    Display filter (Wireshark): `tcp.port == 80`

    Capture broadly and filter afterwards. A capture filter that was too narrow cannot be widened once the traffic has passed.
  ]

  #labstep[Part B · A disciplined capture]

  #utpsteps[
    + Choose the interface carrying the traffic. If unsure, watch the sparklines in the Wireshark start screen.
    + Start the capture, then generate the traffic --- not the other way round.
    + Perform exactly one transaction. One page load, one ping sequence, one login.
    + Stop the capture immediately. Ten seconds of relevant traffic beats ten minutes of noise.
    + Save the raw `.pcapng` before filtering. That file is your evidence.
  ]

  #labnext[the authorised capture is saved as a raw `.pcapng`.]

  #labstep[Part C · Filters that earn their keep]

  #utptable[
    #tabularx(
      columns: (auto, 1fr),
      styles: ((font: "Source Code Pro", size: sizes.footnote), (size: sizes.footnote)),
      header: ([Display filter], [Shows]),
      [ip.addr == 192.168.1.10], [Everything to or from one host],
      [tcp.port == 80 || tcp.port == 443], [Web traffic in both directions],
      [tcp.flags.syn == 1 && tcp.flags.ack == 0], [Connection attempts only],
      [tcp.analysis.retransmission], [Packets Wireshark believes were resent],
      [dns], [Name resolution],
      [icmp], [Ping and unreachable messages],
      [http.request.method == \"GET\"], [Page requests],
    )
  ]

  #warning[
    `ip.addr != 192.168.1.10` does not mean what it appears to. A packet has both a source and a destination address, so the expression is true whenever #emph[either] differs --- which is nearly always.

    Write `!(ip.addr == 192.168.1.10)` instead. The same trap applies to every address and port field.
  ]

  Record the exact display filters you used.

  #labstep[Part D · Read one TCP handshake end to end]

  Filter to a single conversation (right-click a packet, then #emph[Follow $arrow.r$ TCP Stream]) and identify the three-way handshake:

  #include "visuals/01-trace.typ"

  Use the lab’s generated traffic so the expected exchange is under your control. The HTTP display filter hides unrelated traffic but does not create a capture. If no packets appear, check the interface and capture timing before changing the server.

  #include "visuals/01-worked-case.typ"

  ```terminal
  No.  Source        Destination   Proto  Info
  1    192.168.1.10  93.184.216.34 TCP    49152 > 80 [SYN] Seq=0 Win=64240
  2    93.184.216.34 192.168.1.10  TCP    80 > 49152 [SYN, ACK] Seq=0 Ack=1
  3    192.168.1.10  93.184.216.34 TCP    49152 > 80 [ACK] Seq=1 Ack=1
  ```

  Answer from your own capture: which host initiated, what ephemeral port did it choose, and how long elapsed between packets 1 and 3? That last figure is the round-trip time, and it is the number a network engineer actually cares about.

  #tip[
    #strong[No packets at all.] Wrong interface, or a capture filter with a typo. Clear the capture filter and try again.

    #strong[Traffic appears but not yours.] You are probably on a switched network seeing only broadcast and your own frames --- which is normal and correct.

    #strong[HTTPS shows no readable content.] That is TLS doing its job. You can still see the handshake, the SNI hostname, and the timing. Analyse those instead.
  ]

  #exercises[
    Capture a `ping` to an address that does not exist on your subnet. No reply arrives --- so what #emph[does] the capture contain, and what does that tell you about how the host tried to find the destination? Look for ARP.
  ]
]

#include "visuals/01-wireshark-capture-chapter.typ"

#labstep[Explain and extend]

Match one client request to its response using endpoints and stream identity. Record the status and explain where the request path and response body appear.
Save the raw `.pcapng` from the authorised capture with your question, exact display filters and cited packet numbers.
