# 02 - Operating System Tasks, File System and Permissions

> Summary of lecture 02 of Computer Systems. Not official material.

## What an operating system does
- Gives the user an interface (text or graphical).
- Stores and organizes files.
- Drives peripheral devices.
- Supports networking.
- Ships basic tools (a simple text editor, network utilities and so on).

In a network the OS also provides **services**: shared storage, shared printers, mail, web and terminal access, infrastructure services such as DNS and DHCP, and the management of users and their data.

## A short Unix history
Unix was created at AT&T Bell Labs around 1970 (Ritchie, Thompson) and was given to universities for free. In the 1980s hardware vendors built their own variants (HP-UX, Solaris, IRIX ...), which split into two families: **System V** and **BSD**. The **POSIX** standard describes the common interface. **Linux** (1991) is a free Unix-like kernel and today runs most servers.

## User interfaces
- **Character interface:** a terminal emulator (an SSH client on Linux servers, `cmd` on Windows). The terminal type and character set must match between client and server, otherwise keys and accented letters break.
- **Graphical interface:** Windows, Linux desktops, macOS.

In this course the Unix side is learned through commands and shell scripts; Windows is used only for scripting (batch, PowerShell).

## The Unix directory tree
Unix has **one** root `/`; everything, including other disks, hangs below it. Windows has several roots (drive letters).

| Directory | Contents |
|---|---|
| `/dev` | device files, e.g. `/dev/null` (discards everything written to it) |
| `/etc` | configuration files, e.g. `/etc/passwd` (user list) |
| `/home` | users' home directories |
| `/bin`, `/usr/bin`, `/usr/local` | programs and system-wide software |
| `/var` | changing data such as log files |

## Shells
> **Definition.** A *shell* is the program that reads your commands and runs them. Unix shells: `sh` (Bourne, now POSIX shell), `ksh` (Korn), `csh` (C shell), `bash` (Bourne again shell). On Windows the classic one is `cmd`.

Useful bash features:
- **Tab** completes command and file names; if the choice is ambiguous, a second Tab lists the options.
- **Up/Down arrows** browse earlier commands; `history 10` prints the last 10.
- **Aliases:** `alias ll='ls -l'`, then `ll *.txt`.
- **Prompts:** `PS1` is the normal prompt, `PS2` the continuation prompt shown when a command is not finished yet.
- `;` puts several commands on one line, `#` starts a comment.
- **Startup files:** at login `/etc/profile` runs, then `~/.profile` (or `~/.bash_profile` / `~/.bash_login`); `~/.bash_logout` runs at exit. `PATH` lists the directories searched for commands.

## Files and names
Directory entries are mainly **directories** (`d` in `ls -l`) and **regular files** (`-`); there are also named pipes (`p`) and device files in `/dev`.

> **Definition.** A *hard link* is a second name for the same file inside the same file system (the link counter of the file grows). A *soft (symbolic) link* (`l`) is a small file that points to a path, like a Windows shortcut; it can cross file systems and point to directories.

Modern Linux file systems (ext3, ext4) are *journaling*: they log changes, so they stay consistent after a crash.

**Naming:** almost any character is allowed, but stick to letters, digits, `.`, `_`, `-`. Avoid spaces, accented and special characters. Extensions like `.txt` are only a convention, not a file type. A name starting with `.` is hidden from a normal `ls`.

> **Rule (wildcards).** `?` = exactly one character; `*` = any number of characters (also zero); `[abc]` = one of a, b, c; `[!abc]` = any one character except these; `[a-z]`, `[0-9]` = ranges. `*` never matches a leading dot.

> **Example.** Directory contains `r1.txt`, `r2.txt`, `rx.log`, `.secret`. `ls r?.txt` gives `r1.txt r2.txt`; `ls r[!0-9]*` gives `rx.log`; `ls *` does not list `.secret`, but `ls -a` does.

Each file has: name, size, timestamps, owner, owner group, hard-link count and permissions.

## How a command line is read
The shell splits the line at blanks: the first word is the **command**, the rest are its **parameters**. Example: in `cp -r src dst` the command is `cp`, the parameters are `-r`, `src`, `dst`.

## Basic commands
| Purpose | Commands |
|---|---|
| directories | `ls`, `ls -l`, `ls -al`, `pwd`, `cd`, `mkdir`, `rmdir` |
| files | `cp`, `mv`, `rm`, `ln`, `ln -s`, `touch` (create / update time) |
| viewing | `cat`, `head`, `tail`, `more` (forward), `less` (both ways) |
| permissions | `chmod`, `chown`, `chgrp`, `umask`, `passwd` |
| users | `who`, `whoami`, `finger`, `write`, `talk`, `mesg n` |
| misc | `echo`, `date`, `clear`, `diff f1 f2`, `find . -name x`, `man cmd` |
| archives | `tar`, `zip`/`unzip`, `gzip` |
| remote | `ssh user@host`, `ftp`, `mount` (NFS) |

`read x` reads one line from the keyboard into `x`; `read x y` puts the first word into `x` and the rest of the line into `y`.

> **Rule (tar keys).** `c` create, `x` extract, `t` list contents, `v` verbose, `f name` archive file. `tar -cvf notes.tar *.md` packs, `tar -tvf notes.tar` lists, `tar -xvf notes.tar` unpacks.

## Permissions
Every entry has three permission sets: **u** (owning user), **g** (owning group), **o** (others), each made of **r** (read), **w** (write), **x** (execute; for directories: enter). Each set is 3 bits, so it is written as one octal digit: r = 4, w = 2, x = 1.

> **Example.** `chmod 754 run.sh` means u = 7 = rwx, g = 5 = r-x, o = 4 = r-- , shown by `ls -l` as `-rwxr-xr--`. The symbolic form `chmod g+w run.sh` adds write for the group; `chmod o-r run.sh` removes read for others.

> **Rule (umask).** The umask lists the bits that are **taken away** from new files. New files start from 666, new directories from 777. With the usual umask 022: files get 644 (`rw-r--r--`), directories 755. With umask 111 files get 666 (`rw-rw-rw-`).

### Special bits (a fourth leading octal digit)
- **setuid (4):** the program runs with the rights of the file's owner, not of the caller (e.g. `passwd` can update the password file).
- **setgid (2):** on a program, it runs with the file's group; on a directory, new files inherit the **directory's group** instead of the creator's primary group (useful for shared project folders; umask still applies).
- **sticky bit (1):** on a directory, users can delete only their own files (typical for `/tmp`).

In `ls -l` they appear as `s` (or `S` if the x bit is missing) and `t`. Example: `chmod 2775 shared/`.

### Access Control Lists
The u/g/o scheme cannot give one extra person special rights. **ACLs** can: `setfacl -m u:guest:rx file` grants a named user rights, `-R` works recursively, `-d` sets default rights that new files in a directory inherit; `getfacl file` shows them. ACLs work on classic local file systems (ext2/3/4, btrfs) and NFS; `df` shows what is mounted. AFS ignores them and uses its own tool: `fs listacl dir` (`fs la`) and `fs setacl dir` (`fs sa`).

> **Mistake.** Forgetting `x` on a directory: without it you cannot `cd` into it or reach files inside, even if `r` is set.

## In one minute
- OS tasks: user interface, files, devices, network, basic tools; plus network services.
- Unix has one root `/`; know `/dev`, `/etc`, `/home`, `/usr`, `/var`.
- bash: Tab completion, history, aliases, PS1/PS2, `/etc/profile` then `~/.profile`.
- Wildcards `?`, `*`, `[...]`, `[!...]`; `*` skips hidden dot files.
- Hard link = same file, another name; soft link = pointer to a path.
- Permissions u/g/o x r/w/x in octal (r4 w2 x1); umask removes bits (022 gives 644/755).
- setuid, setgid (group inheritance on directories), sticky bit; ACLs via `setfacl`/`getfacl`.
