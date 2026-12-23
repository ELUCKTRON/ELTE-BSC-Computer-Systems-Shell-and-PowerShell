# 03 - Editors, Permissions and Processes

> Summary of exercise sheet 03 of Computer Systems (Shell and PowerShell). Not official material.

## Part 1 - Text editors
Exercises 1-5 create small text files, each time with a different terminal editor, and finally a simple HTML page that is published in the web folder.

| Editor | Style | Save and quit |
|---|---|---|
| `pico` / `nano` | menu at the bottom | Ctrl+O, Ctrl+X |
| `joe` | WordStar-like keys | Ctrl+K X |
| `mcedit` | Midnight Commander, function keys | F2, F10 |
| `vi` / `vim` | modal | `:wq` |

> **Definition (vi modes).** **Normal mode** interprets keys as commands; **insert mode** types text; **command-line mode** (after `:`) runs commands such as save and quit. `Esc` always returns to normal mode.

> **Rule (core vi keys).** `i`/`a` insert before/after the cursor, `o` new line below, `x` delete a character, `dd` delete a line, `yy` copy a line, `p` paste, `u` undo, `/word` search, `:w` save, `:q!` quit without saving.

> **Example.** Create a list with vi: `vi subjects.txt`, press `i`, type the lines, press `Esc`, type `:wq` and Enter.

## Part 2 - Permissions
Every file has an owner (**u**ser), a **g**roup, and everyone else (**o**thers). Each class can have **r**ead, **w**rite and e**x**ecute rights. The superuser (root) ignores these restrictions.

> **Notation.** `ls -l` shows e.g. `-rw-r--r--`: first character is the type (`-` file, `d` directory), then three triples for user, group, others.

There are two ways to change rights with `chmod`:

> **Rule (numeric mode).** Each triple is a sum: $r=4$, $w=2$, $x=1$. So `rw-` $=6$, `r--` $=4$, `rwx` $=7$, and `chmod 640 f` gives `rw-r-----`.

> **Rule (symbolic mode).** `chmod who(+|-|=)rights file`, e.g. `chmod g+w,o-r f`.

> **Example.** File `notes.txt` is `rw-r--r--` (644). Goal: let the group write, stop others reading.

- symbolic: `chmod g+w,o-r notes.txt`
- numeric: user 6, group $4+2=6$, others 0, so `chmod 660 notes.txt`
- check: `ls -l notes.txt` shows `-rw-rw----`

> **Note.** A copy made with `cp` belongs to you and gets default permissions (from `umask`), not necessarily those of the original.

> **Warning.** Removing read permission for others on a file in the web folder makes the web server unable to read it: the browser shows "403 Forbidden".

For directories, `r` allows listing, `w` allows creating/deleting entries, `x` allows entering (`cd`) the directory.

## Part 3 - Processes and signals
The exercises run `sleep 1000` (a harmless process that just waits) and send it different signals, checking with `ps` after each step.

> **Definition.** A **foreground** process owns the terminal; a **background** process (started with `&` or moved with `bg`) runs while the prompt is free. `jobs` lists the shell's jobs, `ps` lists processes with their PID.

| Action | Signal | Effect |
|---|---|---|
| Ctrl+C | SIGINT (2) | interrupt: process ends |
| Ctrl+Z | SIGTSTP (20) | suspend: process still exists, stopped |
| `fg` / `bg` | SIGCONT | continue in foreground / background |
| `kill PID` | SIGTERM (15) | polite termination request |
| `kill -9 PID` | SIGKILL (9) | forced end, cannot be caught |

> **Example.** Suspend a sleep, continue it in the background, then force it to end:

```
sleep 1000      # Ctrl+Z  -> [1]+ Stopped
ps              # sleep is still listed
bg              # continues in the background
kill -9 %1      # or kill -9 <PID>
ps              # sleep is gone
```

To kill a process started in another terminal (e.g. `yes`), log in a second time, find its PID with `ps -u $USER` or `ps aux | grep yes`, and `kill` it.

## Trapping signals
> **Rule.** `trap 'commands' SIG` runs the commands when the shell receives SIG instead of the default action; `trap - SIG` restores the default.

> **Example.** Replace the Ctrl+C behaviour with a message, then restore it:

```
trap 'echo caught Ctrl+C' 2
sleep 100       # Ctrl+C prints the message
trap - 2
sleep 100       # Ctrl+C interrupts again
```

> **Mistake.** SIGKILL (9) and SIGSTOP cannot be trapped; `trap ... 9` has no effect.

## Methods
- Editors: know one modal editor (vi) and one simple one (nano/mcedit) well enough to save and quit.
- Permissions: read `ls -l`, change with `chmod` numeric ($r4+w2+x1$ per class) or symbolic (`u/g/o +/-/= rwx`).
- Processes: `&`, Ctrl+Z, `fg`, `bg`, `jobs`, `ps`, `kill [-signal] PID`.
- Signals in scripts: `trap 'cmd' SIG` to handle, `trap - SIG` to reset.
