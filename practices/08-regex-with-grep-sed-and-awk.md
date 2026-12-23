# 08 - Regular Expressions with grep, sed and awk

> Summary of exercise sheet 08 of Computer Systems (Shell and PowerShell). Not official material.

## Tools at a glance
The sheet solves the same kinds of line-filtering tasks with three tools, so you learn which one fits which job.

> **Definition (regex building blocks).** `[0-9]` one digit, `^` start of line, `$` end of line, `*` repeat 0 or more times, `+` repeat 1 or more times, `( )` group, `|` alternative, `\` escapes a special character. `+`, `|` and `( )` need extended mode: `grep -E`, `sed -E`.

| Tool | Best for | Key forms |
|---|---|---|
| `grep` | keep or drop whole lines | `-v` invert, `-c` count, `-E` extended |
| `sed` | edit text inside lines | `s/a/b/`, `s/a/b/g`, `/a/d` |
| `awk` | work with fields and totals | `BEGIN{}`, `{}` per line, `END{}`, `~`, `!~` |

## Selecting lines with grep (tasks a-e, n)
Each task is one pattern; the difference between "contains a digit" and "is only digits" is the anchors.

> **Example.** On a file with the lines `abc`, `a1`, `42`:

```
grep '[0-9]' f          # a1, 42      (contains a digit)
grep -E '^[0-9]+$' f    # 42          (only digits)
grep -v '[0-9]' f       # abc         (no digit)
grep -vc '[0-9]' f      # 1           (count of lines with no digit)
grep -v "$2" "$1" > new.txt   # copy lines without a given word
```

> **Rule.** To drop lines containing either of two words, pipe two inverted greps (`grep -v apple f | grep -v pear`) or use one alternative (`grep -Ev 'apple|pear' f`).

Lines that are not purely numeric (task n) are `grep -Ev '^[0-9]+$'`.

## The same filter with sed and awk (tasks f, g, o)

```
sed '/apple/d; /pear/d' f
awk '!/apple|pear/' f
awk '$0 !~ /^[0-9]+$/' f       # lines that are not only digits
```

> **Note.** In awk, a pattern with no action prints the matching lines; `$0` is the whole line.

## Substitution with sed (tasks h-j)
> **Rule.** `s/old/new/` replaces the first match on each line, `s/old/new/g` replaces all. With groups, `\1`, `\2` insert what the groups matched.

```
sed "s/$2/$3/g" "$1"                        # replace a word everywhere
sed -E 's/^([0-9])([0-9])$/\2\1/' nums.txt  # 15 -> 51
sed -E 's/^([^ ]+) ([^ ]+)$/\2 \1/' pairs   # "red apple" -> "apple red"
```

> **Mistake.** Single quotes stop the shell from expanding `$2`; when the pattern comes from parameters use double quotes.

## Fields and totals with awk (tasks k, m)
> **Rule.** awk splits each line into fields `$1`, `$2`, ... (space separated by default). `BEGIN` runs once before the first line, the middle block once per line, `END` once after the last line.

```
awk '{ print $2, $1 }' pairs                  # swap two words
awk 'BEGIN { s = 0 } { s += $1 } END { print s }' nums.txt
```

The same sum in pure shell (task l) reads the file with input redirection:

```
s=0
while read n; do s=$((s + n)); done < "$1"
echo $s
```

## Digit tricks with arithmetic (tasks p, q)
> **Method.** Take the last digit with `% 10`, drop it with `/ 10`, repeat while the number is positive. Gluing the digits gives the reverse; adding them gives the digit sum.

```
read n; rev=""; sum=0
while [ $n -gt 0 ]; do
  d=$((n % 10)); n=$((n / 10))
  rev="$rev$d"; sum=$((sum + d))
done
echo "$rev $sum"        # 123 -> 321 6
```

> **Note.** `$(( ... ))` is the shell's built-in integer arithmetic: no `expr`, no escaping of `*`, spaces optional.

## Reversing a file with an array (task r)
Store every line in an array, then print it from the last index down.

```
i=0
while read line; do a[$i]="$line"; i=$((i + 1)); done < "$1"
while [ $i -gt 0 ]; do i=$((i - 1)); echo "${a[$i]}"; done
```

(`tac file` does the same in one command.)

## Methods
- grep: pattern with anchors `^...$` for "only", `-v` to invert, `-c` to count, `-E` for `+` and `|`.
- sed: `/re/d` to delete lines, `s/re/new/g` to replace, groups and `\1` to reorder.
- awk: `!/re/` or `$0 !~` to filter, `$1 $2` for fields, `BEGIN`/`END` for totals.
- Shell arithmetic `$(( ))` with `% 10` and `/ 10` for digit problems.
- Arrays `a[$i]` to buffer a file and print it backwards.
