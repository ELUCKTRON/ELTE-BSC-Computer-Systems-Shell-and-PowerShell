# 06 - Text Processing with sed and awk

> Summary of lecture 06 of Computer Systems. Not official material.

## Input and output in scripts
- `echo text` prints a line; `echo -n text` prints without the newline.
- `read v` reads one line from stdin into `v`.
- `line` copies one line from stdin to stdout, so it **is** a filter.

> **Mistake.** `echo hi | read v; echo $v` prints nothing: the right side of a pipe runs in a subshell, so `v` is set there and lost afterwards. `read` is not a filter.

> **Definition.** `IFS` (Internal Field Separator) holds the characters that split input into words (default: space, tab, newline). `IFS=:` makes `read a b c` split a line of `/etc/passwd` at the colons. Use a single character to keep it predictable.

## Why sed?
`cut` cuts columns and `grep` selects whole lines, but neither can **change text inside a line**. That is the job of sed.

## sed - the stream editor
> **Definition.** `sed` reads its input line by line, applies the editing commands of its script to each line in order, and writes the (changed) line to stdout. The input file itself is not modified.

`sed 's/cat/dog/g' pets.txt` replaces every `cat` with `dog` on every line.

| Option | Meaning |
|---|---|
| `-n` | no automatic printing; only explicit `p` commands output lines |
| `-e script` | add a script part (needed only when giving several) |
| `-f file` | read the script from a file |

Several commands are separated by `;` or written on separate lines. A script file can start with `#!/bin/sed -f` and be made executable.

### Addresses: which lines a command touches
| Address | Lines |
|---|---|
| none | every line |
| `4` | line 4 |
| `$` | last line |
| `2,7` | lines 2 to 7 (`5,$` = line 5 to the end) |
| `/re/` | lines matching the regex |
| `first~step` | `1~2` = odd lines, `3~2` = 3, 5, 7 ... (GNU) |
| `addr,+N` | the address and the N lines after it (GNU) |
| `addr!` | every line **except** these |

### The substitute command
> **Rule.** `[address]s/pattern/replacement/flags`. Flags: `g` all matches in the line; a number `n` only the n-th match; `p` print the line; `w file` append the line to a file.

In the replacement, `&` stands for the whole matched text, and `\1`, `\2` for the parts captured by `\( \)` in the pattern. A backslash escapes a special character (`\.`, `\/`).

> **Example.** `echo 2024-05-17 | sed 's/\([0-9]*\)-\([0-9]*\)-\([0-9]*\)/\3.\2.\1/'` prints `17.05.2024`. And `echo Paris | sed 's/.*/<&>/'` prints `<Paris>`.

### Other commands
- `d` delete the line(s): `sed '1d'` drops a header line.
- `a\text` append a line after, `i\text` insert a line before: `sed '3i\--- break ---'`.
- `y/abc/xyz/` translate characters one by one (like `tr`; both sets must be equally long): `echo tool | sed 'y/ol/ea/'` gives `teea`.
- `q` quit after the addressed line: `sed 10q` = `head -10`.
- `p` print (useful with `-n`): `sed -n '/error/p'` acts like `grep error`.
- Labels and jumps: `:name` defines a label, `b name` jumps always, `t name` jumps only if an `s` command succeeded since the last input line.

```
#!/bin/sed -f
s/draft/final/
t done              # line changed: skip the rest
2,$s/[0-9][0-9]*/#&/  # otherwise mark the first number
b
:done
i\(changed line)
```

> **Mistake.** Quotes matter. With `n=Lea`, `sed "s/NAME/$n/"` inserts `Lea`, but `sed 's/NAME/$n/'` inserts the literal text `$n`, because the shell does not substitute inside single quotes.

The GNU sed manual is the complete reference.

## awk - a small programming language for text
sed is limited: hardly any arithmetic, no real loops or variables. **awk** (named after Aho, Weinberger, Kernighan; GNU version `gawk`) has C-like syntax and is built for line-by-line processing of records with fields.

> **Rule (program structure).** An awk program is a list of `pattern { actions }`. For every input line, each pattern is tested; if it is true (or missing), its actions run. `BEGIN { }` runs once before the first line, `END { }` once after the last.

A pattern can be a regex `/re/` (short for `$0 ~ /re/`) or any condition such as `$2 > 50` or `$1 == "Lea"`.

Ways to run it:
- inline: `awk '{ print $1 }' data.txt`
- from a file: `awk -f prog.awk data.txt`, or a script starting with `#!/usr/bin/awk -f`
- as a filter: `cmd | awk '...'`

### Built-in variables
| Variable | Meaning |
|---|---|
| `$0` | the whole line |
| `$1`, `$2`, ... | fields of the line; `$NF` = last field |
| `NF` | number of fields in this line |
| `NR` | lines read so far (all files) |
| `FNR` | line number within the current file |
| `FS` / `OFS` | input / output field separator (default: blanks / space) |
| `RS` / `ORS` | input / output record separator (default: newline) |

Set `FS` in `BEGIN` or with `-F:` on the command line. `print a, b` puts `OFS` between items; `print a b` puts nothing between.

### Values, arrays, operators
- Variables have no declared type; a value is used as number or string as needed. Concatenation is just writing values next to each other: `x = "ab" "cd"`.
- A string used as a number takes its leading digits: `"3kg" + "2kg"` is 5, `"abc" + 1` is 1.
- Arrays are **associative** (any string as index): `cnt["red"]++`; `("red" in cnt)` tests a key; `delete cnt["red"]`; `length(cnt)`; `for (k in cnt)` loops over keys; `m[i,j]` simulates 2D arrays.
- Operators as in C (`+ - * / % ++ -- && || ! == != < >`), plus `^` for powers (`**` works only in some versions, for example gawk) and `~` / `!~` for regex (non-)match.
- Control flow as in C: `if/else`, `while`, `do-while`, `for(;;)`, `switch` (gawk).

### Built-in functions
- Math: `int(3.9)` = 3, `sqrt`, `sin`, `cos` (radians), `exp`, `log`, `atan2(y, x)`, `rand()` in [0,1); `int(6*rand())+1` is a dice roll.
- Strings: `length(s)`, `split(s, arr, sep)` returns the number of parts, `sprintf(fmt, ...)` formats like C, `substr(s, i, n)`.
- Other: `system("cmd")` runs a shell command, `getline < "file"` reads the next line of a file.

### Worked example: average per student
Input `grades.txt`: lines like `tom 4 5 3`.
```
#!/usr/bin/awk -f
BEGIN { print "Averages:" }
{
  sum = 0
  for (i = 2; i <= NF; i++) sum += $i
  avg[NR] = sum / (NF - 1)
  printf "%s: %.2f\n", $1, avg[NR]
}
END { print NR " students processed" }
```
For `tom 4 5 3` it prints `tom: 4.00`. Fields start at `$2` because `$1` is the name, hence `NF - 1` grades.

## In one minute
- `read` is not a filter (pipe runs it in a subshell); `IFS` sets the word separator.
- sed edits a stream line by line: `sed 's/old/new/g'`, options `-n`, `-e`, `-f`.
- Addresses: `n`, `$`, `a,b`, `/re/`, `x~y`, `!` for negation.
- `&` = matched text, `\1` = first `\( \)` group; other commands `d a i y q p`, jumps `b` and `t`.
- Double quotes let shell variables into a sed script; single quotes do not.
- awk: `pattern { action }`, plus `BEGIN` and `END` blocks.
- Fields `$1..$NF`, counters `NR`/`NF`, separators `FS`/`OFS`; associative arrays; C-like control flow.
