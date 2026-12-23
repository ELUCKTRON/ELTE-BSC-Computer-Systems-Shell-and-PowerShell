# 03 - Processes, Redirection, Filters and Regular Expressions

> Summary of lecture 03 of Computer Systems. Not official material.

## Foreground and background processes
A normal command runs in the **foreground**: the shell waits until it ends. Ending the line with `&` starts it in the **background** and gives the prompt back at once. The shell prints a job number and the process ID, e.g. `[1] 4711`.

| Action | Command |
|---|---|
| list my jobs / all processes | `jobs`, `ps`, `ps -l` |
| live view of processes and load | `top` |
| pause the foreground job | Ctrl+Z |
| move job 1 to foreground / background | `fg %1`, `bg %1` |
| send a signal | `kill -SIGNAL %1` or `kill -SIGNAL 4711` |

> **Example.** `sleep 30 &` returns immediately; `jobs` shows it running; `fg %1` brings it back so the shell waits again; Ctrl+Z then `bg %1` continues it in the background.

### Priorities
> **Rule (nice values).** Normal priority ranges from -20 (most important) to 19 (least important); the default is 0. `nice -n 5 cmd` starts `cmd` 5 steps "nicer" (lower priority). Only root may use negative values. The `NI` column of `top` or `ps -l` shows it.

The POSIX real-time extension adds a second scale 0-99 where a **higher** number means **more** important. Together the two scales give about 140 levels, with all real-time levels above the normal ones.

### Running commands later or after logout
- **cron:** runs jobs on a schedule. System tables in `/etc/crontab`, per-user tables via `crontab`; allowed users are listed in `/etc/cron.allow`.
- **at:** runs a job once at a given time (needs the `atd` service). The commands come from standard input: `at now + 10 minutes < job.sh`, `at 2130 dec 24 < job.sh`.
- **nohup:** a process normally dies when its user logs out. `nohup cmd &` keeps it running; its output goes to `nohup.out` (or redirect it: `nohup cmd > my.log &`).

## Quoting
> **Rule (quotes).** Single quotes `'...'` switch off every special character. Double quotes `"..."` keep `$`, backquote and backslash active, so variables are still substituted. A backslash removes the special meaning of the one character after it.

> **Example.** With `city=Paris`: `echo '$city'` prints `$city`; `echo "I like $city"` prints `I like Paris`; `echo \$city` prints `$city`; `echo x$city` prints `xParis`.

## Redirection
Every process has three standard channels: **stdin (0)** keyboard, **stdout (1)** screen, **stderr (2)** screen.

| Syntax | Meaning |
|---|---|
| `cmd > f` | stdout into file `f` (overwritten, created if missing) |
| `cmd >> f` | stdout appended to `f` |
| `cmd < f` | stdin read from `f` |
| `cmd 2> err` / `2>> err` | stderr into / appended to `err` |
| `echo oops >&2` | write to stderr (the `&` means channel, not a file named 2) |
| `cmd << END` | here document: input lines follow until a line `END` |

```
cat << END
Hello
Line two
END
```

## Pipes and filters
`cmd1 | cmd2` connects stdout of `cmd1` to stdin of `cmd2`. A **filter** is a program that reads stdin and writes stdout, so it can sit in the middle of a pipe. Without a file argument it reads the keyboard until Ctrl+D.

- `wc [-l -w -c]` counts lines, words, characters. `who | wc -l` = number of logged-in users.
- `sort` (`-r` reverse, `-u` unique, `-n` numeric), `uniq` removes adjacent duplicate lines.
- `tee file` copies the stream into a file and passes it on (`-a` appends): `ls -l | tee list.txt | wc -l`.
- `tr set1 set2` replaces each character of set1 with the matching one of set2: `echo hello | tr el ip` gives `hippo`.
- `cut -c2-4` cuts character positions; `cut -f1,3 -d:` cuts fields (default delimiter Tab). `cut -f1,7 -d: /etc/passwd` lists user names and their shells.
- `grep pattern` keeps matching lines. Options: `-v` non-matching, `-i` ignore case, `-w` whole words, `-c` count, `-n` line numbers, `-l` file names only, `-r` recursive.

> **Example.** `grep -rl TODO src/` prints the names of all files under `src` that contain `TODO`.

## Regular expressions
> **Rule (basic regex).** `^` start of line, `$` end of line, `.` any one character, `*` previous item 0 or more times, `[abc]` one of the set, `[^abc]` none of the set, `[a-z]` range.

> **Rule (extended regex, `grep -E` / `egrep`).** `+` one or more, `?` zero or one, `{n}` exactly n, `{n,m}` n to m, `{n,}` at least n, `a|b` alternative, `( )` group. GNU extras: `\w` word character, `\W` non-word, `\s` whitespace, `\<` and `\>` word start and end, `\b` word boundary. `grep -F` matches fixed text (no regex).

Examples:
- `grep -c '^$' f` counts empty lines.
- `grep '^start.*end$' f` lines beginning with `start` and ending with `end`.
- `grep -E '^[+-]?[0-9]+([.,][0-9]+)?$'` a signed number with optional decimal part.
- `grep -E '\<re[a-z]+'` words starting with `re`.

Inside brackets, special characters lose their meaning; `-` is literal at the first or last position (`[-a]`), and `]` is literal right after `[` (`[]x]`).

> **Mistake.** A pattern that starts with `-` is read as an option: `grep '-x' f` fails. Write `grep -e '-x' f` or `grep '\-x' f`.

> **Mistake.** `|` has the lowest priority. `[01][0-9]|2[0-3]:[0-5][0-9]` means "`[01][0-9]` OR `2[0-3]:[0-5][0-9]`". For a time of day write `^([01][0-9]|2[0-3]):[0-5][0-9]$`.

> **Mistake.** `\d` is Perl syntax; plain and extended grep do not know it. Use `[0-9]` (or `grep -P`).

Online testers (regex101, regexr) help to try patterns; almost every programming language supports the same or an extended syntax.

## Text editors and vi
Simple editors (pico/nano, mcedit, joe) show their help on screen. **vi/vim** has two modes:

- **Command mode** (start): `i`, `a`, `o` switch to insert mode; `:w name` save, `:wq` save and quit, `:q!` quit without saving, `:help` help.
- **Insert mode:** type text; `Esc` returns to command mode.
- **Cut, copy, paste:** `dd` cuts the current line, `yy` copies it, `p` pastes; with a count: `3dd`, `4yy`.
- **Named buffers:** `"k2yy` copies 2 lines into buffer `k`, `"kp` pastes buffer `k`.

## In one minute
- `&` = background; `jobs`, `fg %n`, `bg %n`, Ctrl+Z, `kill`; `ps`/`top` to watch.
- nice -20 (high) to 19 (low), default 0; only root goes negative.
- `cron` for schedules, `at` for one-off jobs, `nohup` to survive logout.
- Single quotes: nothing special; double quotes: `$` still works.
- `>`, `>>`, `<`, `2>`, `<<END`; pipes `|` chain filters.
- Key filters: `wc`, `sort`, `uniq`, `tee`, `tr`, `cut`, `grep`.
- Regex: `^ $ . * [ ]`; extended adds `+ ? {n,m} | ( )`.
- vi: `i` to type, `Esc` back, `:wq` save and exit, `:q!` discard.
