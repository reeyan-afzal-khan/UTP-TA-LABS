#import "/.shared/typst/utp.typ": *
#unit("labs", "05-ftp")

#labsection(5, label: <sec:lab05-ftp>)[FTP: a service on top of a working network]

#labproject[Turn a router into a file server, in the right order][
  #strong[Read.] Chapter~#ref(<ch:ftp>)

  Verify connectivity, authentication, and file transfer in that order.

  #include "visuals/05-flow.typ"

  #labstep[Worked example · FTP over the verified two-router link]
  #labsetup[Use fresh eNSP devices with classic VRP. Match interfaces with `display interface brief`. Apply each block to its named device and answer its prompts before moving on.]

  #labstep[R1 server]

  Cable R1 GE0/0/0 to R2 GE0/0/0. This credential is only for the isolated classroom topology.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab05-01.txt", lang: "terminal")

  #labstep[R2 client]

  Configure R2, then prove connectivity.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab05-02.txt", lang: "terminal")

  #labstep[Server file]

  On R1 save a lab configuration, confirming the prompt. Run dir and use the exact filename shown.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab05-03.txt", lang: "terminal")

  #labstep[Client session]

  On R2 connect, enter ftpuser and the lab password when prompted. In the FTP prompt run binary, dir and get. If the server stored a different filename, substitute it.

  #lstinput("/DATA COMMUNICATION & NETWORKING/labs/configs/lab05-04.txt", lang: "terminal")

  #labnext[R2 holds the retrieved file and its byte count matches the copy on R1.]

  A successful ping confirms IP reachability. Check the file to verify the transfer.

  #labstep[Step 1 · Prove IP connectivity first]

  Before touching FTP, ping the server from the client.

  #note[
    FTP is an application-layer service riding on TCP, riding on IP. If IP does not work, FTP cannot, and every FTP symptom you see will be misleading.

    Ping first. Always. It costs five seconds and eliminates three layers of possible causes.
  ]

  #labnext[the IP connectivity test succeeds.]

  #labstep[Step 2 · Enable the server and set its directory]

  #include "visuals/05-trace.typ"

  Use the filename from the save step exactly. If authentication succeeds but retrieval fails, inspect the remote directory and transfer result separately. Keep the classroom credentials restricted to this practice topology.

  #include "visuals/05-worked-case.typ"

  ```terminal
  system-view
  ftp server enable
  ```

  Confirm the file system has something to serve:

  ```terminal
  <R1> dir flash:
  ```

  #labstep[Step 3 · Authorise a user]

  ```terminal
  aaa
   local-user ftpuser password cipher Huawei@123
   local-user ftpuser privilege level 15
   local-user ftpuser service-type ftp
   local-user ftpuser ftp-directory flash:
  quit
  ```

  #warning[
    All four `local-user` lines are required, and omitting any one produces a different, confusing failure:

    No `service-type ftp` --- login is refused even with the correct password. \

    No `ftp-directory` --- login succeeds, then `dir` returns nothing or errors. \

    Insufficient `privilege level` --- read works, upload is denied. \

    Wrong password --- the only failure that says what it means.

    If login behaves oddly, re-read this block before suspecting the network.
  ]

  #labstep[Step 4 · Verify the server is listening]

  ```terminal
  <R1> display ftp-server
  ```

  #labnext[`display ftp-server` confirms that the service is enabled.]

  #labstep[Step 5 · Connect from the client]

  ```terminal
  <R2> ftp 192.168.1.1
  Trying 192.168.1.1 ...
  Press CTRL+K to abort
  Connected to 192.168.1.1.
  220 FTP service ready.
  User(192.168.1.1:(none)):ftpuser
  331 Password required for ftpuser.
  Enter password:
  230 User logged in.
  [R2-ftp]
  ```

  The numeric codes are the protocol telling you where you are. Learn the four that matter:

  #utptable[
    #tabularx(
      columns: (10%, 1fr),
      styles: ((weight: "bold", font: "Source Code Pro", size: 0.88em),),
      header: ([Code], [Meaning]),
      [220], [Server ready --- TCP reached the FTP service],
      [331], [Username accepted, password required],
      [230], [Authenticated],
      [530], [Login failed --- credentials or `service-type`],
      [550], [Action not taken --- permissions or missing file],
    )
  ]

  #note[
    Reaching `220` means IP, TCP, and the FTP service are all working. A failure after 220 is authentication or file permissions --- never routing.

    That single observation splits your troubleshooting in half.
  ]

  Keep the `220`, `331` and `230` replies in your session record.

  #labstep[Step 6 · Transfer in both directions]

  ```terminal
  [R2-ftp] dir
  [R2-ftp] binary
  [R2-ftp] get vrpcfg.zip
  [R2-ftp] put test.txt
  [R2-ftp] quit
  ```

  #warning[
    Set `binary` before transferring anything that is not plain text.

    ASCII mode rewrites line endings, which silently corrupts compressed files, images, and firmware. The transfer reports success and the file is unusable --- one of the more frustrating faults to diagnose, because nothing announces it.
  ]

  #tip[
    #strong[Connection refused.] `ftp server enable` not applied, or you are pinging a different interface than the one you connected to.

    #strong[530 login failed.] Missing `service-type ftp`, or the password was entered in plaintext where cipher was configured.

    #strong[Logged in but `dir` is empty.] `ftp-directory` not set, or set to a path that does not exist.

    #strong[`put` returns 550.] Privilege level too low, or the flash file system is full. Check with `dir flash:`.
  ]

  #exercises[
    Capture the session in Wireshark using the skills from Lab~#labref(<sec:lab01-wireshark>), filtered with `ftp`.

    Find your password in the capture. It is there in plaintext, because FTP does not encrypt the control channel. Then state in one sentence why FTP should not cross an untrusted network, and name the protocol you would use instead.
  ]
]

#include "visuals/05-ftp-chapter.typ"

#labstep[Explain and extend]

Download the saved demo configuration and compare its byte count and contents with the intended source. Record control-session evidence and transfer evidence separately.

Use binary mode for both `get` and `put`. In the existing lab capture, record how the control channel exposes the demonstration credentials.
