# 04 - Shell Variables, Parameters and Logical Tests

> Summary of lecture 04 of Computer Systems. Not official material.

## Variables
> **Definition.** A shell variable holds a **string**. Its name starts with a letter and continues with letters, digits or `_`. It is created by assignment `name=value` (no spaces around `=`) and read with `$name` or `${name}`.

- `count=7`, `msg="Good morning"`, `raw='costs 5$ and 3%'` (single quotes keep `$` literal).
- Even `7` is only the characters "7", not a number.
- `set` lists all variables, `env` lists environment variables (or runs a program with a changed environment), `unset name` deletes a variable.
- Typical environment variables: `PATH` (directories separated by `:`), `PS1`, `HOME`, `LOGNAME`.

> **Rule (scope).** A plain variable exists only in the current shell. `export name` turns it into an **environment variable**, which every program started from this shell inherits (a copy; children cannot change the parent's value).

## Substitution
`$name` is replaced by the value before the command runs: with `pet=cat`, `echo My $pet` prints `My cat`.

> **Mistake.** `echo $pets` looks for a variable called `pets` and prints nothing. Use braces to mark where the name ends: `echo ${pet}s` prints `cats`.

> **Rule (default values).**
> `${v-word}`: the value of `v`, or `word` if `v` is not set.
> `${v=word}`: same, but also assigns `word` to `v` if it was unset.
> `${v?msg}`: if `v` is unset, print `msg` and stop the script.
> `${v+word}`: `word` if `v` is set, otherwise empty.

> **Example.** `unset pet; a=${pet-dog}` makes `a=dog` and `pet` stays unset. `a=${pet=dog}` makes both `a` and `pet` equal to `dog`.

### Command substitution
Putting a command between backquotes, or writing `$(cmd)` (bash/POSIX), runs `cmd` and inserts its output: `today=$(date)`, `me=$(whoami)`. `eval "$x"` treats the content of `x` as a command line and runs it: with `x='date'`, `echo $x` prints the word `date`, while `eval $x` prints the date.

## A first script
```
#!/bin/sh
# hello: prints a greeting
echo Hello from my first script
```
Save it as `hello`, run `chmod +x hello`, then start it with `./hello`. Plain `hello` works only if the directory is in `PATH`. The first line (`#!`, "shebang") names the interpreter.

## Operations
The shell itself knows only **string concatenation**: with `n=5`, `m=$n+1` stores the text `5+1`.

For arithmetic use a helper:
- `let` (bash only): `n=2; let k=n+1` gives `k=3`.
- `expr` (portable, recommended for plain sh): `expr 6 \* 7` prints 42. Operands and operator must be separate words, and `*` must be escaped. Operators: `+ - * / %` and comparisons `< <= > >= = !=`.
- `$(( ))` arithmetic expansion (POSIX): `k=$((n + 1))`.
- `bc` (calculator filter with C-like syntax, loops and functions): `echo '2^10' | bc` gives 1024; `bc -l` loads the math library (`s()` sine, `c()` cosine, `sqrt()`).

```
#!/usr/bin/bc -l
define sq(x) { return (x * x); }
print "7 squared = ", sq(7), "\n"
quit
```

## Command line parameters
| Variable | Meaning |
|---|---|
| `$0` | name of the script |
| `$1` ... `$9` | first nine parameters; `${10}`, `${11}` beyond that |
| `$#` | number of parameters |
| `$*` | all parameters as one list |
| `"$@"` | all parameters, each kept as a separate word |
| `$?` | exit status of the last command |
| `$$` | PID of the current shell |
| `$!` | PID of the last background process |
| `$-` | currently set shell options |

> **Mistake.** `$10` is `$1` followed by the character `0`. Write `${10}`.

> **Example.** Script `args` called as `args red green 'dark blue'`. `for i in $*` loops 4 times (red, green, dark, blue): the quotes are lost. `for i in "$*"` loops once over the whole string. `for i in "$@"` loops 3 times (red, green, dark blue). `for i` without `in` is short for `for i in "$@"`.

`shift` drops `$1` and moves every other parameter one place left (`$2` becomes `$1`, ...), and `$#` decreases by one. A `while` loop with `shift` processes any number of parameters.

## Exit status and truth
Every command returns an **exit status** 0-255, stored in `$?`.

> **Rule.** Exit status 0 = success = **true**. Any other value (usually 1) = failure = **false**. This is the opposite of C, where 0 means false.

`exit n` ends a script with status `n`. Without `exit`, the status of the last command is returned. `true` always returns 0, `false` returns 1.

## Logical tests: `test` and `[ ]`
The shell has no boolean expressions of its own; every command's exit status is the truth value. `test` evaluates a condition; `[ ... ]` is the same command in another spelling.

> **Rule (spaces).** `[ $x -lt 5 ]` needs spaces after `[`, before `]` and around the operator, because `[` is a command and each part is a separate parameter.

| Kind | Operators |
|---|---|
| numbers | `-eq -ne -lt -le -gt -ge` |
| strings | `=` and `!=`; `-z s` empty; `-n s` not empty |
| files | `-f` regular file, `-d` directory, `-e` exists, `-r -w -x` permissions |
| combine | `-a` and, `-o` or, `!` not |

> **Example.**
> `x=4; [ $x -lt 6 ]; echo $?` prints 0 (true).
> `[ "abc" = "abd" ]; echo $?` prints 1 (false).
> `[ $x -eq 4 -a -d /tmp ]` is true if x is 4 and /tmp is a directory.

> **Mistake.** Unquoted empty variables break tests: if `s` is empty, `[ $s = yes ]` becomes `[ = yes ]` and gives a syntax error. Always write `[ "$s" = yes ]`. Also, `=` compares strings, `-eq` compares numbers.

## In one minute
- Variables are strings: `name=value`, read with `$name` / `${name}`; `export` makes them global for child processes.
- `${v-x}`, `${v=x}`, `${v?msg}`, `${v+x}` handle unset variables.
- `$(cmd)` or backquotes insert a command's output.
- Arithmetic needs `expr`, `let`, `$(( ))` or `bc`.
- `$0`, `$1..$9`, `${10}`, `$#`, `$*`, `"$@"`, `shift`.
- Exit status 0 = true, nonzero = false; read it from `$?`, set it with `exit n`.
- `test` / `[ ]` with `-eq`, `=`, `-z`, `-f`, `-d`, `-a`, `-o`, `!`; mind the spaces and quotes.
