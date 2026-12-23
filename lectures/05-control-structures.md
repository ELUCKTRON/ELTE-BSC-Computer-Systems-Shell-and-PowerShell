# 05 - Control Structures and Functions in Shell Scripts

> Summary of lecture 05 of Computer Systems. Not official material.

## Warm-up: taking a string apart with cut
Web forms send data as `key=value` pairs joined by `&`, e.g. `user=kim&pass=1234`. A CGI shell script can split it with two `cut` calls: first on `&` to get one pair, then on `=` to get the value.

```
read query                       # user=kim&pass=1234
user=`echo $query | cut -f1 -d\& | cut -f2 -d=`
pass=`echo $query | cut -f2 -d\& | cut -f2 -d=`
echo "user: $user, password: $pass"
```
A here document (`cat << END ... END`) is a handy way to print an HTML page around the result.

## Branching with if
```
if [ $n -lt 0 ]
then
  echo negative
elif [ $n -eq 0 ]
then
  echo zero
else
  echo positive
fi
```
> **Rule.** After `if` comes **any command**; its exit status decides the branch (0 = true). `[ ]` is just one such command. Line breaks and indentation are optional, but `then`/`fi` must start a new command (new line or after `;`).

> **Example.** `if who | grep -q root; then echo root is logged in; fi` uses the status of `grep` as the condition (`-q` suppresses its output; redirecting to `/dev/null` works too).

### Short forms: && and ||
> **Rule.** `a && b` runs `b` only if `a` succeeded. `a || b` runs `b` only if `a` failed.

`mkdir backup && cp *.txt backup` copies only if the directory was created; `cd /data || exit 1` stops the script if the directory is missing.

## Multi-way branch: case
```
read answer
case $answer in
  [yY]*)  echo yes ;;
  [nN]*)  echo no ;;
  q|Q)    exit 0 ;;
  *)      echo "unknown answer" ;;
esac
```
Each branch is a **wildcard pattern** (same rules as file names), `|` separates alternatives, `;;` ends a branch, `*)` is the default. The first matching branch wins.

## Loops
### for: walk over a list
```
for f in *.log        # also: for w in one two three / for u in `who`
do
  echo "processing $f"
done
```
For a counting loop, generate the numbers with `seq`: `seq 5` gives 1..5, `seq 2 6` gives 2..6, `seq 1 3 10` gives 1, 4, 7, 10 (start, step, end). So `for i in $(seq $N); do ...; done` repeats N times. Bash also has a C-style form `for ((i=1; i<=10; i++))`, but the plain `sh` form is more portable.

### while: repeat while the condition is true
The condition may be several commands; the **last** one's status counts.

```
while read line         # read fails at end of file -> loop stops
do
  echo "got: $line"
done < input.txt
```
> **Mistake.** Reading from the keyboard, `read` never returns false (except on Ctrl+D), so `while read x` loops until you interrupt it with Ctrl+C or Ctrl+D.

> **Example.** Print every argument that is a file:
> `while [ $# -gt 0 ]; do if [ -f "$1" ]; then cat "$1"; else echo "$1: not a file"; fi; shift; done`

### until: repeat while the condition is false
```
answer=yes
until [ "$answer" = no ]
do
  echo -n "Name: "; read name
  echo $name >> names.txt
  echo "Another one? (yes/no)"; read answer
done
```
> **Mistake.** `test` compares plain strings; it does not understand patterns. `[ "$answer" = [Nn]o ]` does not match `No`. Use `case` for patterns.

### select (bash only)
`select item in tea coffee water; do ...; done` prints a numbered menu, reads a choice into `item` and repeats; leave it with `break`.

### Jumps
- `break` leaves the loop; execution continues after `done`.
- `continue` skips the rest of this round and starts the next one.
- `exit n` ends the whole script with status `n`.

## Functions
```
greet()
{
  echo "Hello, $1!"
  return 0
}
greet Anna         # prints: Hello, Anna!
```
- A function is called like a command; its parameters arrive as `$1`, `$2`, ..., `$#` (no named parameters).
- `return n` sets its exit status (not a value to compute with; print a result and catch it with `$(...)` instead).
- Functions may call other functions and must be defined before they are called.
- `. ./mylib.sh` ("dot", source) runs a file in the **current** shell, so its functions and variables remain available afterwards. `unset -f greet` deletes a function.

## Running and debugging a script
| Call | Effect |
|---|---|
| `sh script` | runs it even without the `x` permission |
| `sh -n script` | only checks the syntax, executes nothing |
| `sh -v script` | prints every line as it is read (whole blocks at once) |
| `sh -x script` | prints each command after substitution, just before it runs |

Bash has many more features (arrays, C-style loops ...); the GNU Bash manual is the full reference.

## Worked example: sorting arguments by type
```
for a                  # loop over all parameters
do
  case $a in
    [A-Z]*) upper="$upper $a" ;;
    [a-z]*) lower="$lower $a" ;;
    [0-9]*) break ;;
  esac
done
echo "Capitalised:$upper"; echo "Lowercase:$lower"
```
Called with `Rome paris Oslo 3 Lima`: prints `Rome Oslo` and `paris`; `Lima` is never seen because `break` stops at `3`.

## Worked example: a self-extracting package
A script can **write another script** that recreates files. For each file it prints a here document that `cat`s the content back:

```
#!/bin/sh
# pack: usage  pack f1 f2 ... > bundle.sh
for f
do
  echo "echo unpacking $f 1>&2"
  echo "cat > $f << 'EOF_$f'"
  cat "$f"
  echo "EOF_$f"
done
```
`pack a.txt b.txt > bundle.sh` creates the bundle; `sh bundle.sh` on another machine recreates `a.txt` and `b.txt`. The quoted end marker stops the shell from substituting `$` inside the packed files.

## In one minute
- `if cmd; then ...; elif ...; else ...; fi`; any command's status is the condition.
- `a && b` (b if a succeeded), `a || b` (b if a failed).
- `case $x in pattern) ... ;; *) ... ;; esac` uses wildcard patterns.
- `for x in list`, `seq` for counting, `while`/`until` loops on exit status.
- `while read line; do ...; done < file` reads a file line by line.
- `break`, `continue`, `exit n`; bash `select` builds menus.
- Functions: `name() { ... }`, parameters in `$1...`, `return` gives a status; `. file` sources.
- Debug with `sh -n`, `sh -v`, `sh -x`.
