# 05 - First Shell Scripts: Variables, Parameters and Filters

> Summary of exercise sheet 05 of Computer Systems (Shell and PowerShell). Not official material.

## Writing and running a script
The first exercises print a word or a short joke from a script, then do the same from `.profile`.

> **Rule.** A script starts with the shebang `#!/bin/bash`, needs execute rights (`chmod u+x file`), and runs with `./file` or `bash file`. Lines starting with `#` are comments.

- `echo text` prints and adds a newline; `echo -n text` stays on the same line, so two `echo -n`/`echo` calls give one line.
- `~/.profile` runs at every login: put `echo Hello`, `date` or `cd ~/today` there and log in again to test it.

## Environment variables
> **Definition.** `PATH` is the list of directories (separated by `:`) searched for commands; `PS1` is the main prompt, `PS2` the continuation prompt shown when a command is unfinished (e.g. an open quote).

- `PATH=""` breaks every external command (`ls` is "not found") until you log in again or restore it.
- `PATH=$PATH:.` adds the current directory; put it in `.profile` to keep it.
- `PS1="hello: "` changes the prompt; `PS1='\u@\h:\w> '` shows user, host and directory.
- `env` lists exported variables, `set` lists all variables, `unset name` deletes one.

> **Note.** A colourful prompt uses ANSI escape codes, e.g. `\[\033[01;32m\]` for bold green and `\[\033[00m\]` to reset.

## User variables, export and dot sourcing
> **Rule.** Assign with `name=value` (no spaces around `=`), read with `$name`. A script runs in a child shell, so it only sees variables that were `export`ed; variables set inside a script vanish when it ends, unless the script is run with `. ./script` (dot sourcing) in the current shell.

> **Example.** A script only sees an exported variable:

```
pet=Rex
./hi.sh            # script: echo "Hello $pet"  -> prints "Hello "
export pet
./hi.sh            # -> Hello Rex
unset pet
```

## Arithmetic with expr
> **Rule.** `expr` evaluates integer expressions. Operands and operators must be separated by spaces; `*` and parentheses must be escaped (`\*`, `\(` `\)`). To store the result use command substitution: `x=$(expr 4 + 7)`; the older form puts the command between backticks, which does the same.

> **Example.** $(4-1)\cdot 3$:

```
r=`expr \( 4 - 1 \) \* 3`
echo $r          # 9
```

`/` is integer division (`expr 7 / 2` gives 3) and `%` is the remainder (`expr 7 % 2` gives 1).

## Positional parameters
> **Notation.** `$0` script name, `$1`...`$9` arguments, `$#` their number, `$*` all of them, `$$` the PID of the running script.

> **Example.** `./calc.sh 2 3 4` computing (first + second) times third:

```
s=`expr $1 + $2`
echo `expr $s \* $3`     # 20
```

A missing argument expands to an empty string, so `expr` reports a syntax error; later sheets check `$#` first.

## Keyboard input
`read var` waits for a line and stores it; `read a b` splits the line into words.

> **Example.** Compute $x^2+2x+3$ for a typed number:

```
echo -n "x = "; read x
echo `expr $x \* $x + 2 \* $x + 3`
```

## Filters and pipes
A pipe `a | b` sends the output of `a` into `b`. Each exercise combines a source (`cat file`, `who`, `ls`, `getent passwd`) with one or more filters.

| Filter | Typical use |
|---|---|
| `head -n N` / `tail -n N` | first / last N lines |
| `sort`, `more` | order lines, page through output |
| `wc -l` / `-c` / `-w` | count lines / characters / words |
| `cut -d" " -fN` | Nth field with a given separator |
| `cut -cN-M` | characters N to M |
| `tee file` | show output and save it at the same time |
| `grep pattern` | keep matching lines (`^m` = starts with m) |

> **Example.** Usernames from the account database, also saved to a file:

```
getent passwd | cut -d: -f1 | tee users.txt
```

Users logged in right now: `who | wc -l`. Length of a word: `echo -n "$1" | wc -c`.

> **Example (last parameter).** `$#` is the position of the last argument, so `last=$(echo $* | cut -d" " -f$#)` picks it; then `expr $1 + $last` adds the first and the last value. A complete script first checks that at least 2 parameters exist.

Two more scripts from class show the structures of the next practice in action: `firstname` reads a file line by line (`while read line ... done < $1`) and prints the first word of each line with `cut`; `greeting` loops over the output of `who | cut -f1 -d" "` and greets every logged-in user by the real name found with `finger`.

## Redirection
> **Rule.** `>` overwrite, `>>` append, `<` input, `2>` redirect errors, `2>&1` send errors where stdout goes, `>&2` write to stderr, `/dev/null` discards everything.

> **Example.** Hiding errors, merging both streams, and a here document:

```
ls nothere 2>/dev/null       # hide the error
cmd > log.txt 2>&1           # output and errors into one file
cat <<END                    # here document: lines up to END are the input
<p>My scripts</p>
END
```

## Methods
- Script basics: shebang, `chmod u+x`, `./script`; comments with `#`.
- Variables: `name=value`, `$name`, `export`, `unset`, `. ./script` to keep them.
- Arithmetic: `$(expr a op b)` (or backticks) with spaces and `\*`.
- Arguments: `$1..$9`, `$#`, `$*`, `$0`, `$$`; input with `read`.
- Pipelines: source `|` `head`/`tail`/`sort`/`wc`/`cut`/`grep`/`tee`.
- Redirection: `> >> < 2> 2>&1`, `/dev/null`, here documents `<<WORD`.
