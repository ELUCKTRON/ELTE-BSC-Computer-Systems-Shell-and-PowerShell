# 07 - System Basics and Networks

> Summary of lecture 07 of Computer Systems. Not official material.

## How a Unix/Linux system boots
1. The firmware loads the boot sector (**MBR**) of the boot disk.
2. A boot loader (LILO in older systems, GRUB today) lets you choose an operating system and loads the **kernel**.
3. The kernel starts the first process, **init** (`/sbin/init`).
4. init reads `/etc/inittab`, which sets the default **run level**, and runs the start scripts for that level (`/etc/init.d/rc <level>`).
5. `getty` processes appear on the terminals and offer the login prompt.

> **Definition (run levels).** 0 = shut down, 1 = single-user (maintenance) mode, 2-5 = normal multi-user levels (their exact meaning depends on the distribution, e.g. with or without network or GUI), 6 = reboot.

Modern distributions replaced this SysV init with systemd, but the run level idea survives as "targets".

## Administration basics
Two ways to manage a system:
- **Central admin tools** (YaST on SUSE, SMIT on AIX): convenient, but slow when you need to create hundreds of users.
- **Editing files in `/etc` or scripting** them: `/etc/passwd` and `/etc/shadow` (users and password hashes), `/etc/hosts` (local name table), `/etc/services` (port numbers), `/etc/resolv.conf` (DNS servers), `/etc/inetd.conf` (network daemons), web and mail server configs. Commands such as `useradd` can be driven by a script (e.g. an awk script that reads a list of new users).

## From ARPANET to the Internet
Today a lone computer is almost useless: "the network is the computer". Connection hardware (Ethernet, Wi-Fi, Bluetooth, serial port) is supported by the operating system itself.

- **ARPANET** (US research project, late 1960s) was the first large **packet-switched** network: data travels in packets that carry the sender's and receiver's address, a sequence number and the payload. There is no central node, so the network survives the loss of parts of it.
- Its first protocol was NCP; **TCP/IP** replaced it in 1983.
- Early services: file transfer (FTP), remote terminals (Telnet), shared resources (NFS-like), electronic mail. Voice transport did not succeed then; today it lives on as VoIP.

## Layer models
> **Definition (OSI model).** A reference model with 7 layers; each layer uses the one below and serves the one above.

| # | Layer | Examples |
|---|---|---|
| 7 | Application | HTTP, SSH, Telnet, DNS |
| 6 | Presentation | data formats, encoding |
| 5 | Session | RPC, session handling |
| 4 | Transport | TCP, UDP |
| 3 | Network | IPv4, IPv6, IPsec |
| 2 | Data link | Ethernet frames, MAC addresses, PPP |
| 1 | Physical | cables, radio, RS-232, Bluetooth radio |

The **TCP/IP model** in practice uses 4 layers: application, transport, internet, network interface. Applications just write to and read from a data channel; the routing between hosts stays invisible to them.

## Topologies and devices
- **Star:** all nodes connect to one central device; standard for LANs with twisted-pair cable. **Tree:** stars connected hierarchically. **Ring:** used for backbones. **Bus:** one shared cable (old coax networks). **Linear (daisy chain):** like a bus, but one failing node breaks the chain.
- **Hub / repeater (layer 1):** copy the signal to every port.
- **Switch (layer 2):** center of a star LAN; learns which MAC address sits on which port (MAC table) and forwards each frame only to that port.
- **Bridge (layer 2):** joins two LANs; today a switch function rather than a separate device.
- **Router (layer 3):** connects different networks; uses the IP destination and its **routing table** to choose where each packet goes. Routing protocols that build these tables: RIP, OSPF, EIGRP.

## IPv4 addressing
> **Definition.** An IPv4 address has 32 bits, written as 4 decimal bytes (e.g. 192.168.10.37). It splits into a **network part** and a **host part**; the **netmask** says where the split is.

| Class | First byte | Network / host bits |
|---|---|---|
| A | 0-127 | 8 / 24 |
| B | 128-191 | 16 / 16 |
| C | 192-223 | 24 / 8 |
| D | 224-239 | multicast |
| E | 240-255 | reserved |

Classes are historical; any address can be cut into smaller subnets with a mask.

> **Example.** Host 192.168.10.37, mask 255.255.255.0 (/24). Network (subnet) address = first address = 192.168.10.0. Broadcast = last address = 192.168.10.255. Usable hosts: 256 - 2 = 254. The **gateway** is the router's address in this subnet (often 192.168.10.1); packets for other networks go there.

**Private ranges** (RFC 1918) are not routed on the Internet and can be reused in every LAN: 10.0.0.0/8, 172.16.0.0/12 (172.16.0.0-172.31.255.255), 192.168.0.0/16. Only about $2^{32}$ addresses exist, which is far too few; private ranges plus address translation stretch them.

## Names, IPv6 and DHCP
- Every network interface has its own IP address. `ping host` tests whether it is reachable (if ICMP is not blocked).
- **DNS** maps names to IP addresses (e.g. `www.example.org` to an address). The **TTL** (time to live) field of a packet is decreased by each router; the packet is dropped when it reaches 0, which stops endless loops.
- **IPv6** uses 128-bit addresses written as 8 groups of 4 hex digits, e.g. `2001:0db8:0000:0000:0000:ff00:0042:8329` (zeros can be shortened: `2001:db8::ff00:42:8329`). The first 64 bits are the subnet prefix, the last 64 bits the interface ID. An IPv4 address can be embedded as 80 zero bits, 16 one bits, then the 32 IPv4 bits (`::ffff:192.0.2.1`).
- **DHCP** hands out IP address, mask and gateway automatically from a pool configured on the server; it can be limited to known MAC addresses. The alternative is static, manual configuration.

## Connecting to a server
- Show or set the IP configuration: `ifconfig` or `ip addr` (interfaces like `eth0` and the loopback `lo`); `route` shows the gateway. Distribution tools (YaST, SMIT) do the same graphically.
- Terminal: SSH. Files: FTP, FTP over SSL, or SFTP/SCP. Web: HTTP(S).

**FTP vs HTTP:** FTP is a pure file-transfer protocol, fast, distinguishes binary and text mode, but needs a login like Telnet. HTTP was designed for hypertext but can also upload and download files from any browser, so it is the one used almost everywhere today.

## Publishing web pages with Apache
- Users put pages into `~/public_html` (configurable in the server config, `httpd.conf` or files under `/etc/apache2/`).
- If a directory has `index.html`, that page is returned; otherwise the server may show a file listing like an FTP directory, and everything in it is public.
- **Password protection** per directory: a `.htaccess` file plus a password file.

```
AuthType Basic
AuthName "Members only"
AuthUserFile /home/someuser/.webpasswd
Require user reader
Order deny,allow
Deny from all
Allow from 10.0.0.0/8
```
- `htpasswd -c file user` creates the password file and adds a user; later users are added **without** `-c` (it would overwrite the file). `htdigest` creates digest (MD5) authentication files, which need the `mod_auth_digest` module.
- The server must allow overrides, e.g. `AllowOverride AuthConfig` for user directories.
- **Virtual hosts** let one server answer under several names, each with its own document root (config files in a `vhosts.d` directory).

> **Mistake.** Basic authentication sends the password only Base64-encoded, i.e. readable. Use it only over HTTPS.

## In one minute
- Boot: MBR, boot loader, kernel, `init` + `/etc/inittab` run level, `getty`.
- Run levels: 0 halt, 1 single-user, 2-5 multi-user, 6 reboot.
- ARPANET introduced packet switching; TCP/IP since 1983.
- OSI has 7 layers, TCP/IP 4; switch = layer 2 (MAC), router = layer 3 (IP).
- IPv4 = 32 bits; mask splits network and host; network = first, broadcast = last address.
- Private ranges 10/8, 172.16/12, 192.168/16; IPv6 = 128 bits.
- DNS maps names to addresses, DHCP assigns addresses automatically.
- Apache: `public_html`, `.htaccess` + `htpasswd` for protected directories.
