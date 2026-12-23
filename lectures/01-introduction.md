# 01 - Introduction: Computers, Data and Architecture

> Summary of lecture 01 of Computer Systems. Not official material.

## What the course covers
The course explains what a computer is made of, what the operating system does for us, and how to drive a machine from the command line. The practical goal is scripting: first the Unix/Linux shell (sh/bash), later Windows batch and PowerShell.

## Computers then, now and next
- **Early machines (roughly until 1980):** they did the job of big calculators. Milestones: Colossus (1943), ENIAC (1946, decimal, about 30 tonnes), EDVAC (1949, binary and stored-program), IBM System/360 (1964), minicomputers such as the PDP-11. Operating systems appear in this period, and small control computers (for example Z80 boards) are the ancestors of today's IoT devices.
- **Today:** devices keep shrinking while capacity grows; CPUs have many cores; virtualization, networks and cloud services are normal; almost every device (phone, TV, camera) contains a computer. Supercomputer speed is measured in FLOPS and ranked on the TOP500 list.
- **Tomorrow:** more automation, more artificial intelligence, more image and voice based interaction.

A *general-purpose* computer can run any program; a *special-purpose* (embedded, control) computer is built for one task.

## Processors and the basic architecture
> **Definition.** A *microprocessor* is a general CPU on one chip (today usually 64-bit). A *microcontroller* adds memory and I/O on the same chip and is typically 8-bit; it is used to control devices.

- Speed is given as clock frequency (MHz, GHz). *CISC* processors have many complex instructions, *RISC* processors a small set of simple, fast ones.
- **Cache:** small, fast memory next to the CPU that keeps recently used data, so the slow main memory is accessed less often.
- **TLB:** a cache for address translations (virtual to physical), so the CPU does not have to walk the page table on every access.

> **Definition.** *Von Neumann architecture:* program and data live in the same memory. *Harvard architecture:* instruction memory and data memory are separate (common in microcontrollers).

Required parts: the **CPU** (fetches and executes instructions from memory) and **memory** (RAM and ROM). Optional parts: storage (HDD, SSD) and peripherals. All parts are linked by three buses: **data bus**, **address bus**, **control bus**. Input and output units are often drawn as one I/O block.

## Signals and information
> **Definition.** An *analog* signal can take any value in a continuous range (temperature, sound pressure). A *digital* signal takes only discrete values (the samples stored on a music CD).

Since the 1950s practically all computers are digital and store values in **binary**. ENIAC still used decimal. Octal and hexadecimal are only a shorter way to write binary.

> **Rule (units).** 1 byte = 8 bits. 1 KB = $2^{10}$ = 1024 bytes, 1 MB = 1024 KB, 1 GB = 1024 MB, 1 TB = 1024 GB. A *word* is the natural unit the CPU works with (several bytes).

## Representing numbers
### Natural numbers (fixed point)
With $n$ bits we get $2^n$ different patterns, so the range is $0 \dots 2^n-1$: 1 byte gives 0-255, 2 bytes give 0-65535. One octal digit groups 3 bits, one hex digit groups 4 bits (0-9, a-f).

### Signed integers (usually 4 bytes)
> **Definition.** *Ones' complement:* the first bit is the sign, and $-x$ is obtained by inverting every bit of $x$. *Two's complement:* $-x$ = (invert all bits of $x$) + 1.

| | Ones' complement | Two's complement |
|---|---|---|
| zeros | two (+0 and -0) | one |
| range on 8 bits | -127 ... +127 | -128 ... +127 |

> **Example.** $-6$ on 8 bits. $6 = 00000110$. Ones' complement: $11111001$. Two's complement: $11111001 + 1 = 11111010$. Check: $`11111010 + 00000110 = 1\,00000000`$, the carry falls off, result 0.

Two's complement is what real CPUs use, because addition and subtraction need no special case for the sign.

### Real numbers (floating point)
Storing the integer part and fraction part side by side wastes space. Instead a number is written in normal form:

$$x = \pm M \cdot A^{K}, \quad M < 1$$

where $M$ is the mantissa, $A$ the base and $K$ the exponent (characteristic).

> **Example.** Base 10: $517 = 0.517 \cdot 10^3$. Base 2: $13 = 1101_2 = 0.1101_2 \cdot 2^4$.

> **Rule (IEEE 754).** Single precision, 4 bytes: 1 sign bit, 8 exponent bits, 23 mantissa bits. Double precision, 8 bytes: 1 sign bit, 11 exponent bits, 52 mantissa bits.

> **Mistake.** Floating point values are approximations. Many decimal fractions (for example 0.1) have no exact binary form, so comparing floats with `==` is risky.

## Characters and code tables
Computers only store numbers, so each character needs an agreed number. A **code table** is this mapping; *coding* and *decoding* translate between symbols and numbers.

- **ASCII:** 7-bit table, for example `A` = 65 (41h), `a` = 97.
- **UTF-8:** variable-length encoding of Unicode (1-4 bytes per character); plain ASCII text is also valid UTF-8.

## Storage devices
- **Main memory:** RAM is volatile (SRAM: fast, used for caches; DRAM: cheaper, main memory; DDR, DDR2 ... DDR4 generations). ROM-type memory keeps its content without power (ROM, PROM, EPROM, EEPROM, flash).
- **Flash:** each cell stores a bit as an electric charge in a transistor. *NOR* flash lets you read and write individual bytes (comfortable, good for code). *NAND* flash is accessed block by block, but it is denser, faster to write and cheaper (SSDs, USB sticks).
- **Magnetic:** tape (still used for backups and archives), floppy disks and hard disks; a bit is the magnetic polarity of a tiny region.
- **Optical:** CD, DVD, Blu-ray; the laser light reflected from pits and lands encodes the bits.

## Clients, servers and operating systems
A **client** usually serves one user and needs keyboard, screen and mouse. A **server** serves many users over the network and often has no local input or output devices at all. Beyond hardware, they differ in the operating system and applications installed.

Common operating systems: Linux distributions (SUSE, Ubuntu, Red Hat, Debian), other Unix systems, macOS/iOS, Windows (desktop and server editions). Each offers a **graphical** and a **character (text)** user interface; this course mostly uses the text one.

## Connecting to a remote machine
Terminal rooms are gone; today we reach servers over the network.

- **Hardware:** wired Ethernet (RJ-45 connector, twisted-pair cable, 10/100/1000 Mbit/s) or Wi-Fi (IEEE 802.11 a/b/g/n/ac). Serial and parallel ports are obsolete; USB only in special cases.
- **Unencrypted protocols:** Telnet (terminal), FTP (file transfer), HTTP (web).
- **Encrypted protocols:** SSH for terminal and file copy, HTTPS (HTTP over SSL/TLS). They rely on asymmetric cryptography such as RSA.
- **Tools on Windows:** an SSH client such as PuTTY for a terminal session, an SCP/SFTP client such as WinSCP for copying files.

> **Mistake.** Telnet and plain FTP send the password as readable text over the network. Use SSH/SFTP instead.

## In one minute
- A computer = CPU + memory, optionally storage and I/O, connected by data, address and control buses.
- Von Neumann: shared memory for code and data; Harvard: separate memories.
- Everything is stored in binary; 1 KB = 1024 bytes.
- Negative integers: two's complement, $-x$ = invert + 1, range $-2^{n-1} \dots 2^{n-1}-1$.
- Reals: floating point $\pm M \cdot A^K$; IEEE 754 single = 1+8+23 bits, double = 1+11+52 bits.
- Characters are numbers via code tables (ASCII, UTF-8).
- Flash: NOR = byte access, NAND = block access, cheaper and denser.
- Log in remotely with encrypted protocols (SSH), never Telnet/FTP.
