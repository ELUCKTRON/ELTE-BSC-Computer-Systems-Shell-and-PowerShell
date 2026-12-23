# 06 - Control Structures: test, if, case and Loops

> Summary of exercise sheet 06 of Computer Systems (Shell and PowerShell). Not official material.

## Review: common expr mistakes
The sheet opens with four broken assignments; each shows one rule.

> **Mistake.** (backticks and `$( )` both mean command substitution)

- `a=expr 2 + 3`: no command substitution, so the shell tries to run `2` with `a=expr` as a temporary variable.
- `a=$(expr 2+3)`: no spaces, so expr sees one string and just prints `2+3`.
- `a= $(expr 2 + 3)`: the space after `=` makes `a` empty and runs the result `5` as a command.
- `a=$(2+3)`: without `expr` the shell tries to run a command named `2+3`.

Further review tasks: increment the number stored in a file (`n=$(cat $1); expr $n + 1 > $1`), square it, copy a file after `read`ing source and target names, print a word in big letters with `figlet`, subtract two read numbers.

## grep and tr
> **Example.** Searching with grep and translating characters with tr:

- `grep -lr word dir`: names of files under `dir` (recursively) that contain `word`.
- `grep -w word file`: lines containing `word` as a whole word; `grep -w 'word$' file`: lines ending in it.
- `echo $1 | tr a-z A-Z`: lower case to upper case.
- `tr '(){}' '{}[]' < f`: maps each character to the one in the same position, all in one pass.

> **Pitfall.** Doing the bracket swap in two steps, `()` to `{}` first, then `{}` to `[]`, also turns the new braces into square brackets. Either do `{}` to `[]` first, or map all four characters in a single `tr`.

## test and exit status
> **Rule.** `test expr` (or `[ expr ]`, with spaces inside the brackets) returns exit status 0 for true and 1 for false; `$?` holds the status of the last command.

| Kind | Operators |
|---|---|
| numbers | `-eq -ne -lt -le -gt -ge` |
| strings | `=`, `!=`, `-z` (empty) |
| files | `-f` regular file, `-d` directory, `-e` exists |
| combine | `-a` and, `-o` or, `!` not |

> **Example.** Is `$1` between 3 and 8 (inclusive)?

```
test $1 -ge 3 -a $1 -le 8; echo $?    # 0 = yes, 1 = no
```

Quote strings: `test "$1" = "abc"` still works when `$1` is empty.

## if
> **Rule.** `if cond; then ...; elif cond; then ...; else ...; fi`. Each keyword starts a new command (new line or `;`).

> **Example.** Greeting by time of day:

```
h=`date +%H`
if [ $h -lt 12 ]; then echo "Good morning"
elif [ $h -lt 18 ]; then echo "Good afternoon"
else echo "Good evening"
fi
```

Other tasks of this kind: divisibility (`[ $(expr $n % 10) -eq 0 ]`), checking that a file exists before reading it (`[ -f value.txt ]`), checking `$#` before using parameters, and a birthday greeting in `.profile` (compare `date +%m%d` with a fixed value).

## case
> **Rule.** `case` compares a word with patterns, top to bottom, and runs the first matching branch; `;;` ends a branch and `*)` catches everything else, so it is the natural place for a help message.

```
case $1 in
  -l) ls ;;
  -d) date ;;
  -w) who ;;
  *)  echo "usage: $0 -l|-d|-w" ;;
esac
```

The same can be written with an `if`/`elif` chain comparing strings; `case` is just shorter and also supports patterns like `[0-9]*` or `a|b`.

> **Example (interval with 2 or 3 arguments).** Use `$#`: with 2 arguments the interval runs from 0 to the second argument, with 3 from the second to the third; set `lo` and `hi` in an `if`, then test `$1 -ge $lo -a $1 -le $hi`.

## Loops
> **Rule.** The shell has three loop forms:

- `for v in list; do ...; done` runs once per word of the list.
- `while cond; do ...; done` repeats while the condition is true.
- `until cond; do ...; done` repeats while the condition is false.

> **Mistake.** `for i in seq 5` loops over the two words `seq` and `5`, so the body runs twice. Put `seq 5` in command substitution, `for i in $(seq 5)`, to loop over 1..5.

> **Example (each user once).** Remove duplicate logins with `sort | uniq` before looping:

```
for u in `who | cut -d" " -f1 | sort | uniq`
do echo "Hello $u"; done
```

> **Example (while with a counter and a sum).** Read four numbers and add them:

```
i=1; sum=0
while [ $i -le 4 ]
do read x; sum=`expr $sum + $x`; i=`expr $i + 1`
done
echo $sum
```

Reading words until `end`: `read w; while [ "$w" != end ]; do ...; read w; done`.

## A menu with until
The condition part of `until` may contain several commands; only the last one's status counts. So the menu can be printed and read inside the condition and the loop stops when the choice is 3.

> **Example.** A three-item menu that repeats until the user picks 3:

```
until
  echo "1) add  2) multiply  3) quit"
  read c
  [ "$c" = 3 ]
do
  case $c in
    1) ./add.sh ;;
    2) ./mul.sh ;;
    *) echo "wrong choice" ;;
  esac
done
```

## Methods
- Avoid the four `expr` mistakes: substitution, spaces, no space after `=`, `expr` itself.
- `grep -l -r -w`, anchors `^`/`$`; `tr set1 set2` for character mapping, mind the order.
- Conditions with `test`/`[ ]` and `$?`; operators for numbers, strings, files.
- `if/elif/else/fi` for ranges; `case ... esac` for option switches with a `*)` help.
- `for` over `$(seq N)` or command output; `while`/`until` with counters, `read` loops, menus.
