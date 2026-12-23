# 07 - Script Practice: Loops over Arguments and Files, grep and sed

> Summary of exercise sheet 07 of Computer Systems (Shell and PowerShell). Not official material.

## Factorial with a parameter check
Compute $N! = 1\cdot 2\cdots N$ for $N$ given as `$1`.

> **Example.** Check the argument, then multiply 1..N in a loop:

```
if [ $# -eq 0 ]; then echo "usage: $0 N"; exit 1; fi
f=1
for i in `seq $1`; do f=`expr $f \* $i`; done
echo $f            # ./fact.sh 5  -> 120
```

> **Warning.** An unescaped `*` in `expr` is expanded by the shell to the file names of the directory.

## Summing an unknown number of arguments
The same task (add all arguments, at most 9) is solved several ways:

1. `for x in $*; do s=$(expr $s + $x); done`
2. Build one expression and let `expr` evaluate it: `expr $(echo $* | sed 's/ / + /g')`.
3. With `shift`: add `$1`, then `shift` moves `$2` into `$1`, and so on until `$#` is 0.
4. Treat the arguments as an array (`args=("$@")`, then `${args[$i]}`).

> **Example (shift).** Consume the arguments one by one:

```
s=0
while [ $# -gt 0 ]; do s=`expr $s + $1`; shift; done
echo $s            # ./sum.sh 4 5 6 -> 15
```

Extensions: reject a call when `$#` is outside 1..9, and print help when there are no arguments or `$1` is `-help`.

## Reading a file line by line
> **Rule.** Two forms:

```
while read line; do ...; done < file     # loop runs in the current shell
cat file | while read line; do ...; done # loop runs in a subshell
```

Variables changed inside the piped version are lost after `done`, so a counter printed after the loop shows its old value. Use the `< file` form when the result is needed later.

> **Example (odd/even lines).** Number the lines with a counter and send them to two files:

```
n=0
while read line; do
  n=`expr $n + 1`
  if [ `expr $n % 2` -eq 1 ]; then echo "$line" >> odd.txt
  else echo "$line" >> even.txt; fi
done < $1
```

Check first that `$1` is given and `[ -f $1 ]`.

> **Example (prime test per line).** For each number $n$ try divisors $d=2..n-1$; if no `expr $n % $d` is 0 (and $n\ge 2$), print the number with a `*`.

Words until `end` into a sorted file: append every word to a temporary file with `>>`, then `sort tmp > words.txt` and remove `tmp`.

## Background watcher and messages
> **Example (wait until a user logs in).** Poll `who` every 30 seconds:

```
until who | grep -qw "$1"; do sleep 30; done
echo "$1 is here"
```

Start it with `./watch.sh someuser &`. Check `$#` first, and check that the name exists with `getent passwd "$1"`.

Writing to another terminal: find its device with `tty` (e.g. `/dev/pts/2`) and `echo msg > /dev/pts/2` in a loop with `sleep 10`, six times for one minute; or use `write user`.

## Scripts as filters
> **Rule.** A filter reads stdin when it gets no file argument. Pattern: `if [ $# -eq 0 ]; then data=$(cat); else data="$*"; fi`. Then both `./sum.sh 1 2 3` and `echo 1 2 3 | ./sum.sh` work.

## Small phone book
Data file: one `name;number` per line. The first argument selects the action.

| Switch | Action | Tools |
|---|---|---|
| `-a` | add a name and number | `echo`, `>>` |
| `-d` | delete a person's lines | `grep -v`, temp file, `mv` |
| `-s` | search a person | `grep` anchored at line start |
| `-c` | count persons | `cut`, `sort`, `uniq`, `wc -l` |
| `-o` | names in alphabetical order | `cut`, `sort`, `uniq` |

> **Example.** One `case` branch per switch:

```
case $1 in
  -a) echo "$2;$3" >> book.txt ;;
  -d) grep -v "^$2;" book.txt > tmp; mv tmp book.txt ;;
  -s) grep "^$2;" book.txt ;;
  -c) cut -d";" -f1 book.txt | sort | uniq | wc -l ;;
  -o) cut -d";" -f1 book.txt | sort | uniq ;;
esac
```

`uniq` matters because one person may have several numbers.

## Renaming with tr
Upper-case the given file names: `for f in $*; do mv "$f" $(echo $f | tr a-z A-Z); done`. To let `$1` choose the direction, read it, `shift`, then use `a-z A-Z` or `A-Z a-z`.

## sed and regular expressions
> **Definition (regex basics).** `[a-z]` character range, `^` line start, `$` line end, `*` zero or more, `+` one or more (extended regex), `( )` group, `\` escape.

> **Rule (sed substitution).** `sed 's/old/new/g'` replaces every match on each line; several `-e` expressions run in order.

> **Example (decode an address written in words).** Two substitutions, output shown and saved:

```
sed -e 's/ at /@/' -e 's/ dot /./g' coded.txt | tee decoded.txt
```

`ann at mail dot example dot org` becomes `ann@mail.example.org`; `tee` shows and saves the result.

> **Example (validate the coded form).** Accept only lines like `word at word dot word`:

```
grep -E '^[A-Za-z0-9_]+ at [A-Za-z0-9_]+( dot [A-Za-z0-9_]+)+$' coded.txt
```

Compare `grep -c` of this pattern with `wc -l` to see if any line is invalid.

## Methods
- Loop with `for i in $(seq $1)` and `expr` (escape `*`) for factorials and sums.
- Variable argument lists: `$*`, `shift`, arrays; check `$#` and print help.
- Files: `while read line ... done < file`, counters with `expr`, `>>` to split output.
- Background loops with `sleep`, `&`, `who | grep`; messages via `/dev/pts/N`.
- Filters: fall back to stdin with `cat` when no arguments are given.
- Text database: `grep`, `grep -v`, `cut`, `sort`, `uniq`, `wc`.
- `sed 's/a/b/g'` with several `-e`, `tee`; validate with `grep -E` anchored patterns.
