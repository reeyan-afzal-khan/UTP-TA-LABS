#import "/.shared/typst/utp.typ": *

#roadmap(
  [Data Communication & Networking],
  [Read a packet, build working links, and demonstrate a client–server network in eNSP.],
  (
    [Observe and configure],
    [OSI and TCP/IP layers · Wireshark filters · Huawei VRP interfaces],
    [Annotate a packet exchange and ping across a two-router link.],
    [#link(<sec:lab01-wireshark>)[Lab 1 · Packet capture] \
     #link(<sec:lab02-ensp>)[Lab 2 · eNSP topology]],
  ),
  (
    [Route between networks],
    [Static routes · Backup paths · Single-area OSPF],
    [Show which route takes over after a link goes down.],
    [#link(<sec:lab03-static>)[Lab 3 · Static routes] \
     #link(<sec:lab04-ospf>)[Lab 4 · OSPF]],
  ),
  (
    [Add network services],
    [FTP client and server · DHCP address pools · DHCP relay],
    [Transfer a file and show a remote client receiving a lease.],
    [#link(<sec:lab05-ftp>)[Lab 5 · File transfer] \
     #link(<sec:lab06-dhcp>)[Lab 6 · Address allocation]],
  ),
  (
    [Build a switched LAN],
    [Eth-Trunk · LACP negotiation · VLAN access, trunk, and hybrid ports],
    [Verify link redundancy and traffic isolation between VLANs.],
    [#link(<sec:lab07-lacp>)[Lab 7 · Link aggregation] \
     #link(<sec:lab08-vlan>)[Lab 8 · VLANs]],
  ),
  (
    [Connect sites over a WAN],
    [Serial links · HDLC and PPP · PAP and CHAP],
    [Verify a working PPP link and compare two authentication exchanges.],
    [#link(<ch:wan>)[Read · WAN links] \
     #link(<sec:lab09-wan>)[Lab 9 · Serial WAN]],
  ),
  (
    [Integrated eNSP network],
    [IPv4 addressing · Static routes · Client–server service · TCP],
    [Demonstrate the network and explain what happens across two or three layers.],
    [#link(<fig:project-evaluation>)[Project rubric] \
     Demonstration and report],
  ),
  final-label: [Group project],
  resources: [#link(<ch:toolkit>)[Install the lab tools] · #link(<ch:foundations>)[Layers, addresses, and frames]],
)
