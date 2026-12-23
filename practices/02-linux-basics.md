# 02 - Linux Basics: Remote Access, Files and Archives

> Summary of exercise sheet 02 of Computer Systems (Shell and PowerShell). Not official material.

## Part 1 - Working with a remote server from Windows
The first tasks connect a Windows client to the course's Linux server.

- **File transfer:** a graphical client (e.g. WinSCP) uses SCP/SFTP (or plain FTP) to copy files to the server.
- **Remote shell:** a terminal client (e.g. PuTTY) opens an SSH (or older telnet) session; from then on every command runs on the Linux machine.
- **Personal web page:** an `index.html` placed in the web folder of the home directory (here `public/public_html`) becomes visible in a browser under the user's URL.

> **Definition (ASCII vs binary transfer).** In ASCII mode the client converts line endings between Windows (`CRLF`) and Unix (`LF`); in binary mode bytes are copied unchanged. Text files may use ASCII mode, images and archives must use binary mode.

> **Warning.** Transferring a picture or zip in ASCII mode corrupts it, because bytes that look like line endings get rewritten.

> **Note.** The web page must be readable by "others", otherwise the web server cannot serve it (see the permissions sheet).

## Part 2 - First Linux commands
Each task practises one command. The pattern is always: find the option in `man`, try it, check the result with `ls` or `cat`.

| Task | Command(s) |
|---|---|
| list directory, detailed view | `ls`, `ls -l`, `ls -la` |
| read the manual | `man ls` |
| move around, show current path | `cd dir`, `cd ..`, `cd` (home), `pwd` |
| make a file from output | `echo text > file` |
| make a file by typing | `cat > file` (end with Ctrl+D) |
| show a file | `cat file` |
| make a directory, copy | `mkdir`, `cp` |
| date in a custom format | `date +%m-%d` |
| who is logged in | `who` |
| links | `ln`, `ln -s` |
| search by size / name | `find` |
| compare two files | `diff` |
| archives | `zip`/`unzip`, `tar` |

> **Example.** A dated working folder and a file inside it:

```
mkdir $(date +%d_%m)
echo "Ada, Wonderland" > ada.txt
cp ada.txt $(date +%d_%m)/
who > who.txt
```

## Redirection
> **Rule.** `>` writes stdout into a file (overwriting it), `>>` appends to it, `<` feeds a file as stdin.

> **Example.** `who > who.txt` saves the list of users; `date >> who.txt` adds the date at the end without deleting the list.

## Hard links vs symbolic links
> **Definition.** `ln a.txt h.txt` creates a **hard link**: a second name for the same inode (same data, same link count +1). `ln -s a.txt s.txt` creates a **symbolic link**: a small file that stores the path `a.txt`.

Differences you can observe with `ls -li`:

- The hard link shows the same inode number as the original; the symlink has its own inode and is shown as `s.txt -> a.txt`.
- Deleting `a.txt` leaves `h.txt` fully readable, while `s.txt` becomes a dangling link.
- Symlinks can point to directories and across file systems; hard links cannot.

## Finding and comparing
> **Example.** `find ~ -type f -size +2` lists files in the home directory bigger than 2 blocks (512-byte units by default). `diff old.txt new.txt` prints the lines that differ, marked with `<` (first file) and `>` (second file).

## Archiving
> **Example.** Packing all text files and unpacking them again with zip and with tar:

```
zip texts.zip *.txt      # pack and compress
unzip texts.zip          # unpack
tar -cvf texts.tar *.txt # create a tar archive
tar -xvf texts.tar       # extract it
```

Add `-z` to tar (`-czvf`) to gzip-compress the archive.

> **Mistake.** `tar -cvf *.txt texts.tar` treats the first txt file as the archive name and overwrites it. The archive name always follows `-f`.

## Talking to other users
`talk user` opens a chat with a logged-in user; `mesg no` blocks incoming messages, `mesg y` allows them again.

## Methods
- Remote work: SCP/SFTP client for files (binary mode for non-text), SSH client for the shell.
- Look up options with `man <command>` before guessing.
- Create files with `echo ... >` or `cat >`, inspect with `cat`/`ls -l`.
- Redirection: `>` overwrite, `>>` append, `<` input.
- Links: hard link = same inode, symbolic link = stored path; check with `ls -li`.
- `find` with `-size`/`-name`, `diff` to compare, `zip`/`tar` to archive.
