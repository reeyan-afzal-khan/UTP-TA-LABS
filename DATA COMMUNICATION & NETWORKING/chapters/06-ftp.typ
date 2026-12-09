#import "/.shared/typst/utp.typ": *
#unit("chapters", "06-ftp")

= FTP Service and File Transfer <ch:ftp>

#chapterguide[Confirm direct IPv4 reachability and review the basic VRP views.][Transfer a file in binary mode using an authorized FTP account.]

== Service model

FTP transfers files between a client and server. Here R1 is the server, R2 the client, and both share `10.0.12.0/24`.

#utpfig([Lab~5. Verify IP reachability on this link before opening FTP.], label: <fig:ftp-topology>)[
  #canvas({
    node((0, 0), [R1], name: "server", ..router)
    node((8, 0), [R2], name: "client", ..router)
    connect("server", "client", draw: blue, line-width: widths.thick)
    node((4, 0.12), [`10.0.12.0/24`], ..netlabel, anchor: "south")
    node((0, -0.68), [*FTP server* \ `G0/0/1` · `10.0.12.1`], ..netlabel, anchor: "north", align: center)
    node((8, -0.68), [*FTP client* \ `G0/0/1` · `10.0.12.2`], ..netlabel, anchor: "north", align: center)
  })
]

=== The two FTP connections

#conceptfig([Commands stay connected. Data moves separately.], [The solid control connection stays open. Each listing or file transfer uses a separate data connection.], label: <fig:ftp-channels>)[
  #canvas({
    node((0, 0), [R2], name: "c", ..router)
    node((7, 0), [R1], name: "s", ..server)
    node(below-of("c", 0.1), [client 10.0.12.2], ..netlabel)
    node(below-of("s", 0.1), [server 10.0.12.1], ..netlabel)
    connect((rel: (0.55, 0.45), to: "c"), (rel: (-0.9, 0.45), to: "s"), ..flowarrow, draw: teal, start: arrow-tip("to", line: 0.4pt), end: arrow-tip("to", line: 0.4pt))
    node(along((rel: (0.55, 0.45), to: "c"), (rel: (-0.9, 0.45), to: "s"), t: 50%), [Control • TCP port 21], font: font("small", weight: "bold", fill: teal), anchor: "south")
    connect((rel: (0.55, -0.45), to: "c"), (rel: (-0.9, -0.45), to: "s"), ..flowarrow, draw: orange, dash: "dashed", start: arrow-tip("to", line: 0.4pt), end: arrow-tip("to", line: 0.4pt))
    node(along((rel: (0.55, -0.45), to: "c"), (rel: (-0.9, -0.45), to: "s"), t: 50%), [Data • one transfer], font: font("small", weight: "bold", fill: orange), anchor: "north")
  })
]

Login, commands such as `dir`, `get` and `put`, and status replies travel over the #term[control connection]. The listing or file bytes use the #term[data connection]. In active mode, the server normally starts that connection from TCP port 20. In passive mode, the client connects to the data port announced by the server. The data connection closes when the transfer ends. #link("https://www.rfc-editor.org/info/rfc959")[RFC 959]

#note[
  If login succeeds and `dir` stalls, check the data connection first. The login reply already confirms that the control connection works.
]

#utptable[
  #tabularx(
    columns: (auto, auto, auto, auto),
    header: ([Device], [Role], [Interface], [Address]),
    [R1], [FTP server], [G0/0/1], [`10.0.12.1/24`],
    [R2], [FTP client], [G0/0/1], [`10.0.12.2/24`],
  )
]

== Step 1: prove IP connectivity before touching FTP

```terminal
[R1] interface GigabitEthernet 0/0/1
[R1-GigabitEthernet0/0/1] ip address 10.0.12.1 24
[R2] interface GigabitEthernet 0/0/1
[R2-GigabitEthernet0/0/1] ip address 10.0.12.2 24
<R1> ping 10.0.12.2
```

#note[
  Verify IP reachability before troubleshooting FTP.
]

== Step 2: enable the FTP server and define its working directory

Enable the server on R1 and set its default directory to `flash:/`.

```terminal
[R1] ftp server enable
[R1] set default ftp-directory flash:/
```

== Step 3: authorize an FTP user

Under AAA, create user `huawei`, set its password, service type, privilege, and FTP directory.

```terminal
[R1] aaa
[R1-aaa] local-user huawei password cipher huawei123
[R1-aaa] local-user huawei service-type ftp
[R1-aaa] local-user huawei privilege level 15
[R1-aaa] local-user huawei ftp-directory flash:/
```

== Step 4: verify the server process

Use `display ftp-server` to confirm that the service is running on TCP port 21.

#vrpbox[\<R1\> display ftp-server][
  #vrp(
    (raw("  FTP server is "), [#higreen[running]]),
    (raw("  Max user number             5"),),
    (raw("  User count                  0"),),
    (raw("  Timeout value(in minute)    30"),),
    (raw("  Listening port              21"),),
    (raw("  Acl number                  0"),),
    (raw("  FTP server's source address 0.0.0.0"),),
  )
]

#vrpread[`running` confirms the service started, and `Listening port 21` is the control channel from #figref(<fig:ftp-channels>). `User count 0` is expected before R2 connects.]

#checklist[
  Before login, prove that IP works, the server is running, and the user has the correct service type and directory.
]

== Step 5: log in from R2

```terminal
<R2> ftp 10.0.12.1
User(10.0.12.1:(none)): huawei
Enter password: ********
[R2-ftp]
```

#vrpbox[\<R2\> ftp 10.0.12.1][
  #vrp(
    (raw("Trying 10.0.12.1 ..."),),
    (raw("Press CTRL+K to abort"),),
    (raw("Connected to 10.0.12.1."),),
    (raw("220 FTP service ready."),),
    (raw("User(10.0.12.1:(none)):huawei"),),
    (raw("331 Password required for huawei."),),
    (raw("Enter password:"),),
    ([#higreen[230 User logged in.]],),
    (raw("[ftp]"),),
  )
]

#vrpread[the reply codes are the evidence, not the absence of an error. `220` is the server greeting, `331` means the username was accepted and a password is wanted, `230` means the session is authenticated. The prompt changing to `[ftp]` confirms you are now in the FTP client view.]

The `[R2-ftp]` prompt confirms that the device is now in the FTP client session view.

== Step 6: inspect, download, and upload files

#conceptfig([Read transfer direction from the client.], [`get` downloads from R1 to R2. `put` uploads from R2 to R1.], label: <fig:ftp-transfer-direction>)[
  #canvas({
    let endpoint = (..utpbox, min-width: 3.3, min-height: 1.5)
    node((0, 0), [#strong[R1] \ FTP server], name: "server", ..endpoint)
    node((8, 0), [#strong[R2] \ FTP client], name: "client", ..endpoint)
    connect((rel: (0, 0.31), to: "server.east"), (rel: (0, 0.31), to: "client.west"), ..utparrow)
    node((4, 0.44), [#strong[`get`] • download], font: font("small", fill: teal), anchor: "south")
    connect((rel: (0, -0.31), to: "client.west"), (rel: (0, -0.31), to: "server.east"), ..flowarrow)
    node((4, -0.44), [#strong[`put`] • upload], font: font("small", fill: blue), anchor: "north")
  })
]

Use `dir` before and after transfers, and select binary mode for the configuration archive.

```terminal
[R2-ftp] dir
[R2-ftp] binary
[R2-ftp] get vrpcfg.zip vrpnew.zip
```

If `vrpcfg.zip` is absent on R1, run `save` to create it.

To upload a file:

```terminal
[R2-ftp] put vrpnew.zip vrpnew2.zip
```

Check the server directory with `dir` to confirm that the upload arrived, then close the FTP session with `bye`.

== Step 7: clean up carefully

Remove only the test files created by the exercise.

```terminal
<R1> delete flash:/vrpnew2.zip
<R2> delete flash:/vrpnew.zip
```

#warning[
  Deletion is destructive. Verify the full path and filename; never erase the entire `flash:/` directory.
]

== A practical troubleshooting order

#utpsteps[
  + Ping the server IP from the client.
  + Run `display ftp-server` on R1 and confirm the service is running.
  + Check the local user’s password, service type, privilege, and FTP directory.
  + Attempt login and distinguish a connectivity failure from an authentication failure.
  + Use `dir` to verify the expected file and directory before transfer.
  + After `get` or `put`, inspect the destination directory to prove the file arrived.
]
