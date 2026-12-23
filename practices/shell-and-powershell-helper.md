# Shell and PowerShell Helper

> The same job in both languages, side by side: commands, syntax, common mistakes and ready scripts.

> **The big idea.** A Unix shell passes **text** through a pipe, so you cut and search strings. PowerShell passes **objects**, so you read properties such as `.Name` and `.Length`. Most differences below come from this.

## 1. Start: run a script, get help

| Task | Shell | PowerShell |
|---|---|---|
| file and first line | `script.sh`, first line `#!/bin/sh` | `script.ps1`, no special first line |
| allow it to run | `chmod u+x script.sh` | `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` |
| run it | `./script.sh a b`<br>`sh script.sh a b` | `.\script.ps1 a b`<br>`& "C:\my dir\script.ps1" a b` |
| run once without changing the policy | `sh script.sh` | `powershell -ExecutionPolicy Bypass -File script.ps1` |
| load functions into this session | `. ./lib.sh` | `. .\lib.ps1` |
| comment | `# text` | `# text` or `<# block #>` |
| help for a command | `man ls` | `Get-Help Get-ChildItem` |
| find a command | `which ls` | `Get-Command *item*`, `Get-Alias ls` |
| what can this object do? | (only text) | `Get-Date \| Get-Member` |
| check syntax / trace each step | `sh -n s.sh`, `sh -x s.sh` | `Set-PSDebug -Trace 1` (off: `0`) |

## 2. Files and folders

| Task | Shell | PowerShell |
|---|---|---|
| where am I? | `pwd` | `Get-Location` |
| change folder | `cd dir`, `cd ..`, `cd` (home) | `Set-Location dir`, `cd ..`, `cd ~` |
| list / with details | `ls`, `ls -la` | `Get-ChildItem`, `Get-ChildItem -Force` |
| list also subfolders | `ls -R` | `Get-ChildItem -Recurse` |
| only some files | `ls *.txt` | `Get-ChildItem -Filter "*.txt"` |
| only files / only folders | `find . -type f`<br>`find . -type d` | `Get-ChildItem -File`<br>`Get-ChildItem -Directory` |
| make a folder | `mkdir logs` | `New-Item -ItemType Directory logs` |
| make an empty file | `touch a.txt` | `New-Item -ItemType File a.txt` |
| copy file / folder | `cp a b`, `cp -r dir1 dir2` | `Copy-Item a b`, `Copy-Item dir1 dir2 -Recurse` |
| move / rename | `mv a b` | `Move-Item a dir`, `Rename-Item a b` |
| delete file / folder | `rm a`, `rmdir d`, `rm -r d` | `Remove-Item a`, `Remove-Item d -Recurse` |
| show a file | `cat a.txt` | `Get-Content a.txt` |
| does it exist? | `[ -f a.txt ]`, `[ -d dir ]` | `Test-Path a.txt` |
| find by name | `find . -name "*.c"` | `Get-ChildItem -Recurse -Filter "*.c"` |
| find by size | `find . -size +1M` | `Get-ChildItem -Recurse \| Where-Object { $_.Length -gt 1MB }` |
| last change | `ls -l a.txt` | `(Get-Item a.txt).LastWriteTime` |
| compare two files | `diff a b` | `Compare-Object (Get-Content a) (Get-Content b)` |
| links | `ln a hard`, `ln -s a soft` | `New-Item -ItemType HardLink h -Value a` |
| pack | `zip a.zip *.txt`<br>`tar -czvf a.tar.gz dir` | `Compress-Archive -Path *.txt -DestinationPath a.zip` |
| unpack | `unzip a.zip`<br>`tar -xzvf a.tar.gz` | `Expand-Archive -Path a.zip -DestinationPath out` |

> **Permissions (shell).** Three groups: user, group, others. Read = 4, write = 2, execute = 1, added up per group. `chmod 640 f` gives `rw-r-----`; `chmod g+w,o-r f` changes only what you name. Usual values: 644 for files, 755 for scripts and folders.

> **Mistake.** In `tar -cvf` the archive name comes right after `-f`. `tar -cvf *.txt a.tar` overwrites your first text file.

## 3. Printing, variables and quotes

| Task | Shell | PowerShell |
|---|---|---|
| print a line | `echo "hello"` | `"hello"` or `Write-Output "hello"` |
| print to the screen only | `echo "hello" >&2` | `Write-Host "hello" -ForegroundColor Green` |
| print without a new line | `echo -n "hello"` | `Write-Host "hello" -NoNewline` |
| formatted | `printf "%s: %.2f\n" pi 3.14159` | `"{0}: {1:N2}" -f "pi", 3.14159` |
| set a variable | `name=Ada` (no spaces!) | `$name = "Ada"` |
| use it | `echo "Hi $name"` | `"Hi $name"` |
| text right after the name | `"${name}s"` | `"${name}s"` |
| expression inside text | `"sum: $((2 + 3))"` | `"sum: $(2 + 3)"` |
| nothing replaced | `'$name stays'` | `'$name stays'` |
| escape one character | `"cost: \$5"` | ``"cost: `$5"`` |
| store command output | `today=$(date)` | `$today = Get-Date` |
| read from the keyboard | `echo -n "N: "; read n` | `$n = Read-Host "N"` |
| default if not set | `${v:-word}` (use only)<br>`: ${v:=word}` (also store) | `if (-not $v) { $v = "word" }` |
| list all / delete one | `set`, `unset name` | `Get-Variable`, `Remove-Variable name` |
| empty it, keep it | `name=""` | `Clear-Variable name` |
| constant | `readonly max=10` | `Set-Variable max 10 -Option Constant` |
| environment variable | `export CITY=Rome`, `env` | `$env:CITY = "Rome"`, `Get-ChildItem Env:` |
| add to the path | `PATH=$PATH:~/bin` | `$env:Path += ";C:\tools"` |

> **Mistake.** `Write-Host` output can't be piped or saved with `>`. Use `Write-Output` (or just the value) for results, `Write-Host` for messages.

> **Mistake.** `x = 5` in the shell runs a command called `x`. No spaces around `=`.

## 4. Numbers and types

| Task | Shell | PowerShell |
|---|---|---|
| calculate | `x=$((2 + 3 * 4))`<br>`x=$(expr 2 + 3 \* 4)` | `$x = 2 + 3 * 4` |
| remainder | `$((7 % 3))` | `7 % 3` |
| whole-number division | `$((7 / 2))` gives 3 | `[math]::Floor(7 / 2)` gives 3 |
| decimals | `echo "scale=2; 7 / 2" \| bc` | `7 / 2` gives 3.5 |
| count up | `i=$((i + 1))` | `$i++` |
| power, root | `echo "2^10" \| bc`<br>`echo "sqrt(16)" \| bc` | `[math]::Pow(2, 10)`<br>`[math]::Sqrt(16)` |
| text to number | (text is used as a number) | `[int]"65"`, `[double]"2.5"` |
| number to text | (always text) | `[string]65` |
| letter and its code | `printf "%d" "'A"` | `[int][char]"A"`, `[char]65` |
| other number bases | `echo "ibase=16; FF" \| bc` | `[convert]::ToInt32("FF", 16)` |
| to binary | `echo "obase=2; 9" \| bc` | `[convert]::ToString(9, 2)` |
| list of numbers | `seq 2 6`, `seq 2 2 6` | `2..6` |
| random 1 to 6 | `shuf -i 1-6 -n 1` | `Get-Random -Minimum 1 -Maximum 7` |

> **Mistake.** In PowerShell the **left** side decides: `"7" + 3` is the text `73`, but `7 + "3"` is the number `10`. `Read-Host` always returns text, so write `[int](Read-Host "N")`.

> **Mistake.** `expr` needs a space around every part, and `*` must be written `\*`. `expr 2+3` only prints `2+3`.

## 5. Parameters and special variables

| Meaning | Shell | PowerShell |
|---|---|---|
| first, second parameter | `$1`, `$2`, `${10}` | `$args[0]`, `$args[1]` |
| how many | `$#` | `$args.Count` |
| all of them | `"$@"` (separate), `"$*"` (one text) | `$args` |
| the last one | `echo "$*" \| cut -d" " -f$#` | `$args[-1]` |
| script name | `$0` | `$MyInvocation.MyCommand.Name` |
| named parameter | (use `case` and `shift`) | `param([int]$N, [string]$File)` |
| required parameter | `${1?name missing}` | `param([Parameter(Mandatory=$true)]$N)` |
| move them one left | `shift` | (not needed) |
| set them again | `set -- a b c` | (not needed) |
| did the last command work? | `$?` (0 = yes) | `$?` (`$true` = yes), `$LASTEXITCODE` |
| process ID of the script | `$$` | `$PID` |
| ID of the last background job | `$!` | `(Get-Job)[-1].Id` |
| current item in a pipe | (use `read`) | `$_` |
| nothing | `""`, `/dev/null` | `$null` |

> **Mistake.** `param(...)` must be the first statement in a PowerShell script. Put comments above it, but no code.

## 6. Comparing and testing

| Test | Shell `[ ... ]` | PowerShell `( ... )` |
|---|---|---|
| numbers equal / not equal | `[ $a -eq $b ]`, `-ne` | `$a -eq $b`, `-ne` |
| less, less or equal | `-lt`, `-le` | `-lt`, `-le` |
| greater, greater or equal | `-gt`, `-ge` | `-gt`, `-ge` |
| text equal / not equal | `[ "$a" = "$b" ]`, `!=` | `$a -eq $b` (ignores case), `-ceq` (exact) |
| text empty / not empty | `[ -z "$s" ]`, `[ -n "$s" ]` | `$s -eq ""`, `$s -ne ""` |
| wildcard | `case $s in a*) ... esac` | `$s -like "a*"` |
| regular expression | `echo "$s" \| grep -qE "^a"` | `$s -match "^a"` |
| and / or / not | `[ x ] && [ y ]`, `\|\|`, `!` | `-and`, `-or`, `-not` or `!` |
| file, folder | `[ -f f ]`, `[ -d d ]` | `Test-Path f -PathType Leaf`<br>`Test-Path d -PathType Container` |
| readable, writable, executable | `[ -r f ]`, `[ -w f ]`, `[ -x f ]` | `(Get-Item f).IsReadOnly` |
| is it a whole number? | `echo "$1" \| grep -qE "^-?[0-9]+$"` | `$x -match "^-?\d+$"` |
| only letters? | `echo "$1" \| grep -qE "^[A-Za-z]+$"` | `$x -match "^[a-z]+$"` |

> **Mistake.** `<` and `>` are redirection in both languages, not comparison. `if ($a > 5)` creates a file called `5`.

> **Mistake.** `[$x -eq 5]` fails. `[` is a command, so it needs spaces: `[ "$x" -eq 5 ]`. Keep variables in quotes, or an empty one breaks the test.

## 7. Decisions

### if, else if, else

```sh
if [ "$n" -gt 10 ]; then
  echo "big"
elif [ "$n" -eq 10 ]; then
  echo "ten"
else
  echo "small"
fi
```

```powershell
if ($n -gt 10) {
  "big"
} elseif ($n -eq 10) {
  "ten"
} else {
  "small"
}
```

### case and switch

```sh
case "$1" in
  -d)      date ;;
  -l|-ls)  ls ;;
  [0-9]*)  echo "a number" ;;
  *)       echo "use -d or -l" ;;
esac
```

```powershell
switch -Wildcard ($args[0]) {
  "-d"     { Get-Date; break }
  "-l*"    { Get-ChildItem; break }
  "[0-9]*" { "a number"; break }
  default  { "use -d or -l" }
}
```

> **Remember.** The shell stops at the first match. PowerShell runs **every** match unless you write `break`.

## 8. Loops

### Count from 1 to 5

```sh
for i in $(seq 1 5); do
  echo "$i"
done
```

```powershell
for ($i = 1; $i -le 5; $i++) {
  $i
}
# shorter: 1..5
```

### Go through a list

```sh
for f in *.txt; do
  echo "file: $f"
done
```

```powershell
foreach ($f in Get-ChildItem *.txt) {
  "file: $($f.Name)"
}
```

### Repeat while true, or until true

```sh
i=1
while [ "$i" -le 3 ]; do
  echo "$i"; i=$((i + 1))
done

until [ "$i" -eq 0 ]; do
  i=$((i - 1))
done
```

```powershell
$i = 1
while ($i -le 3) {
  $i; $i++
}

do {
  $i--
} until ($i -eq 0)
```

> **Remember.** `break` leaves the loop and `continue` starts the next round, in both languages. `do { } until ( )` in PowerShell always runs at least once; the shell's `until` checks first.

> **Mistake.** `for i in seq 5` loops over the two words `seq` and `5`. You need `$(seq 5)`.

## 9. Functions

```sh
add() {
  echo $(($1 + $2))
}
r=$(add 2 3)
echo "$r"        # 5
```

```powershell
function Add($a, $b = 1) {
  return $a + $b
}
$r = Add 2 3
$r               # 5
```

| Task | Shell | PowerShell |
|---|---|---|
| call it | `add 2 3` | `Add 2 3` or `Add -a 2 -b 3` |
| give back a value | print it, catch it with `$(...)` | `return $x` |
| success or failure | `return 0`, `return 1` | `return $true`, `return $false` |
| variable only inside | `local x=5` | `$x = 5` (already local) |
| change the outer variable | `x=5` | `$script:x = 5`, `$global:x = 5` |

> **Mistake.** Call PowerShell functions **without** brackets and commas. `Add(2, 3)` passes one parameter, an array.

## 10. Text

| Task | Shell | PowerShell |
|---|---|---|
| length | `${#s}` | `$s.Length` |
| upper / lower case | `echo "$s" \| tr a-z A-Z` | `$s.ToUpper()`, `$s.ToLower()` |
| replace | `echo "$s" \| sed "s/old/new/g"` | `$s.Replace("old", "new")` |
| replace with a pattern | `echo "$s" \| sed "s/[0-9]//g"` | `$s -replace "[0-9]", ""` |
| characters 2 to 5 | `echo "$s" \| cut -c2-5` | `$s.Substring(1, 4)` |
| second word | `echo "$s" \| cut -d" " -f2` | `$s.Split(" ")[1]` |
| last word | `echo "$s" \| awk '{ print $NF }'` | `$s.Split(" ")[-1]` |
| first 5 words | `echo "$s" \| cut -d" " -f1-5` | `$s.Split(" ")[0..4] -join " "` |
| split into lines | `echo "$s" \| tr " " "\n"` | `$s -split "\s+"` |
| join with commas | `paste -sd, words.txt` | `(Get-Content words.txt) -join ","` |
| contains? | `echo "$s" \| grep -q "abc"` | `$s.Contains("abc")` |
| count one character | `echo "$s" \| tr -cd "," \| wc -c` | `$s.Split(",").Count - 1` |
| backwards | `echo "$s" \| rev` | `-join $s[($s.Length - 1)..0]` |
| remove spaces at the ends | `echo "$s" \| xargs` | `$s.Trim()` |

> **Remember.** `-replace`, `-split` and `-match` use regular expressions; `.Replace()` and `.Split()` use plain text. `-csplit`, `-creplace` and `-cmatch` respect upper and lower case.

## 11. Arrays and tables

| Task | Shell (bash) | PowerShell |
|---|---|---|
| make an array | `a=(red green blue)` | `$a = "red", "green", "blue"` |
| empty array | `a=()` | `$a = @()` |
| first / last item | `${a[0]}`, `${a[-1]}` | `$a[0]`, `$a[-1]` |
| size | `${#a[@]}` | `$a.Count` |
| add an item | `a+=(black)` | `$a += "black"` |
| all items | `"${a[@]}"` | `$a` |
| array inside an array | (not possible) | `$m = 1, @(2, 3)`, then `$m[1][0]` |
| is it in there? | (use a loop) | `$a -contains "red"` |
| filter | (use a loop) | `1, 2, 3, 4 -lt 3` gives 1, 2 |
| table with keys | `declare -A h; h[apple]=3` | `$h = @{ apple = 3; pear = 5 }` |
| read / set a key | `${h[apple]}`, `h[kiwi]=7` | `$h["apple"]`, `$h.kiwi = 7` |
| all keys | `"${!h[@]}"` | `$h.Keys` |

A list you can change in place (PowerShell):

```powershell
$l = [System.Collections.ArrayList](5, 3, 8)
$null = $l.Add(1)        # 5 3 8 1
$l.Insert(0, 9)          # 9 5 3 8 1
$l.Contains(3)           # True
$l.Sort()                # 1 3 5 8 9
```

> **Remember.** Arrays need `#!/bin/bash`. Plain `sh` has only one list: the parameters. Use `set -- a b c` and `"$@"`.

## 12. Reading and writing files

### Read line by line

```sh
while read -r line; do
  echo "line: $line"
done < file.txt
```

```powershell
foreach ($line in Get-Content file.txt) {
  "line: $line"
}
```

### Go through every word

```sh
while read -r line; do
  for word in $line; do
    echo "$word"
  done
done < file.txt
```

```powershell
Get-Content file.txt | ForEach-Object {
  foreach ($word in $_ -split "\s+") {
    $word
  }
}
```

| Task | Shell | PowerShell |
|---|---|---|
| write (replace) | `echo "x" > f` | `"x" > f` or `Set-Content f "x"` |
| add at the end | `echo "x" >> f` | `"x" >> f` or `Add-Content f "x"` |
| errors to a file | `program 2> err.txt` | `program 2> err.txt` |
| errors and output together | `program > all.txt 2>&1` | `program > all.txt 2>&1` |
| throw output away | `program > /dev/null` | `program \| Out-Null` or `program > $null` |
| file as input | `program < f` | `Get-Content f \| program` |
| several lines of text | `cat << END ... END` | `@" ... "@` |
| line number 3 | `sed -n 3p f` | `(Get-Content f)[2]` |
| save a table | (plain text) | `Export-Csv f.csv -NoTypeInformation` |
| load a table | `cut -d, -f1 f.csv` | `Import-Csv f.csv` |

For very large files, a reader keeps only one line in memory:

```powershell
$r = [System.IO.StreamReader]::new("C:\data\big.txt")
while ($null -ne ($line = $r.ReadLine())) {
  $line
}
$r.Close()
```

> **Mistake.** `cat f | while read x; do n=$((n+1)); done` loses `n` afterwards, because the loop runs in a separate shell. Use `done < f`.

> **Mistake.** Windows PowerShell saves `>` files as UTF-16, which Linux tools can't read well. Use `Set-Content f -Encoding ASCII` or `Out-File f -Encoding utf8` for files you share.

## 13. Pipes and filters

| Task | Shell | PowerShell |
|---|---|---|
| lines with a word | `grep "word" f` | `Select-String -Pattern "word" f` |
| exact upper and lower case | (normal) | `Select-String "word" f -CaseSensitive` |
| ignore case | `grep -i "word" f` | (normal) |
| lines without it | `grep -v "word" f` | `Select-String "word" f -NotMatch` |
| whole word only | `grep -w "word" f` | `Select-String "\bword\b" f` |
| how many lines match | `grep -c "word" f` | `@(Select-String "word" f).Count` |
| with line numbers | `grep -n "word" f` | (shown already) |
| in all files below | `grep -rl "word" dir` | `Get-ChildItem dir -Recurse -File \| Select-String "word"` |
| first / last 5 lines | `head -n 5 f`, `tail -n 5 f` | `Get-Content f -TotalCount 5`<br>`Get-Content f -Tail 5` |
| sort, reverse | `sort f`, `sort -r f` | `Get-Content f \| Sort-Object -Descending` |
| sort as numbers | `sort -n f` | `Get-Content f \| Sort-Object { [int]$_ }` |
| sort, no repeats | `sort -u f` | `Get-Content f \| Sort-Object -Unique` |
| count repeats | `sort f \| uniq -c` | `Get-Content f \| Group-Object -NoElement` |
| count lines, words, characters | `wc -l f`, `wc -w f`, `wc -c f` | `Get-Content f \| Measure-Object -Line -Word -Character` |
| one column | `cut -d"," -f2 f` | `Get-Content f \| ForEach-Object { $_.Split(",")[1] }` |
| show and save | `program \| tee f` | `program \| Tee-Object f` |
| change characters | `tr "()" "{}" < f` | `(Get-Content f).Replace("(", "{").Replace(")", "}")` |

> **Mistake.** `uniq` only removes repeats that stand next to each other. Always `sort` first.

> **Mistake.** `Measure-Object -Line` skips empty lines. For the real number of lines use `@(Get-Content f).Count`.

## 14. Working with objects (PowerShell)

| Task | Command |
|---|---|
| keep some objects | `Get-ChildItem \| Where-Object { $_.Length -gt 0 }` |
| only files, older way | `dir \| Where-Object { -not $_.PSIsContainer }` |
| do something with each | `Get-ChildItem -File \| ForEach-Object { "$($_.Name): $($_.Length) bytes" }` |
| choose columns | `Get-Process \| Select-Object Name, Id` |
| only the value, no heading | `Get-ChildItem \| Select-Object -ExpandProperty Name` |
| own column | `Get-Process \| Select-Object Name, @{ Name = "MB"; Expression = { $_.WS / 1MB } }` |
| five largest files | `dir -Recurse -File \| Sort-Object Length -Descending \| Select-Object -First 5` |
| sum, average, largest | `dir -File \| Measure-Object Length -Sum -Average -Maximum` |
| changed in the last week | `dir \| Where-Object { $_.LastWriteTime -gt (Get-Date).AddDays(-7) }` |
| show as table / list | `Get-Process \| Format-Table`, `Get-Process \| Format-List` |

## 15. Regular expressions

| Pattern | Meaning | Example |
|---|---|---|
| `^`, `$` | start and end of the line | `^apple`, `apple$` |
| `.` | any one character | `a.ple` |
| `*`, `+`, `?` | 0 or more, 1 or more, 0 or 1 times | `ab*`, `[0-9]+`, `colou?r` |
| `{n}`, `{n,m}` | exactly n times, n to m times | `[0-9]{3}` |
| `[abc]`, `[a-z]`, `[^0-9]` | one of these, a range, none of these | `^[A-Z]` |
| `a\|b`, `( )` | either one, a group | `(cat\|dog)s` |
| `\b` | edge of a word | `\b[0-9]{3}\b` = numbers with exactly 3 digits |
| `\.` | the dot itself | `\.txt$` |
| `\d`, `\w`, `\s` | digit, word character, space | `\d` works in PowerShell and `grep -P`, not in `grep -E` |

| Ready pattern | Regular expression |
|---|---|
| time 00:00 to 23:59 | `^([01][0-9]\|2[0-3]):[0-5][0-9]$` |
| simple e-mail address | `^[A-Za-z0-9._-]+@[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$` |
| whole number | `^[+-]?[0-9]+$` |
| decimal number | `^[+-]?[0-9]+([.,][0-9]+)?$` |
| empty line | `^$` |

> **Remember.** `+ ? { } | ( )` need `grep -E` or `sed -E`. In PowerShell they always work with `-match`, `-replace` and `Select-String`.

> **Mistake.** Wildcards and regular expressions are different. `-like "s*"` means "starts with s". `-match "s*"` matches **everything**; write `-match "^s"`.

## 16. sed and awk, with PowerShell versions

| Task | sed / awk | PowerShell |
|---|---|---|
| replace in every line | `sed 's/cat/dog/g' f` | `(Get-Content f) -replace "cat", "dog"` |
| delete matching lines | `sed '/cat/d' f` | `(Get-Content f) -notmatch "cat"` |
| delete 3-digit numbers | `sed -E 's/\b[0-9]{3}\b//g' f` | `(Get-Content f) -replace "\b\d{3}\b", ""` |
| odd lines only | `sed -n '1~2p' f` | (see the script in part 19) |
| lines 2 to 4 | `sed -n '2,4p' f` | `(Get-Content f)[1..3]` |
| swap two words | `sed -E 's/^(\w+) (\w+)$/\2 \1/' f` | `(Get-Content f) -replace "^(\w+) (\w+)$", '$2 $1'` |
| swap single characters | `echo pilot \| sed 'y/lo/ra/'` | `"pilot".Replace("l", "r").Replace("o", "a")` |
| use a shell variable | `sed "s/$old/$new/g" f` | `(Get-Content f).Replace($old, $new)` |
| print one column | `awk '{ print $2 }' f` | `Get-Content f \| ForEach-Object { $_.Split(" ")[1] }` |
| other separator | `awk -F: '{ print $1 }' f` | `Get-Content f \| ForEach-Object { $_.Split(":")[0] }` |
| add up a column | `awk '{ s += $1 } END { print s }' f` | `(Get-Content f \| Measure-Object -Sum).Sum` |
| only if a condition is true | `awk '$2 > 50 { print $1 }' f` | `Where-Object { [int]$_.Split(" ")[1] -gt 50 }` |
| number the lines | `awk '{ print NR ". " $0 }' f` | `$i = 1; Get-Content f \| ForEach-Object { "$i. $_"; $i++ }` |

> **awk in one line.** `awk 'BEGIN { before } pattern { for each line } END { after }' file`. `$0` is the whole line, `$1` the first word, `$NF` the last word, `NF` the number of words, `NR` the line number. Give it a shell variable with `-v name="$value"`.

## 17. Processes, users and jobs

| Task | Shell | PowerShell |
|---|---|---|
| list processes | `ps`, `ps aux`, `top` | `Get-Process` |
| find one | `ps aux \| grep ssh` | `Get-Process \| Where-Object { $_.Name -like "s*" }` |
| start in the background | `program &` | `Start-Job -ScriptBlock { Start-Sleep 10 }` |
| list jobs / get the result | `jobs`, `fg %1`, `bg %1` | `Get-Job`, `Receive-Job -Id 1` |
| end a process | `kill 4711`, `kill -9 4711` | `Stop-Process -Id 4711`, `$p.Kill()` |
| end a job | `kill %1` | `Stop-Job -Id 1`, `Remove-Job -Id 1` |
| only show what would happen | (not available) | `Stop-Process -Name notepad -WhatIf` |
| start a program | `nano f` | `Start-Process notepad` |
| wait | `sleep 5` | `Start-Sleep 5` |
| keep running after logout | `nohup program &` | (scheduled task) |
| who am I? | `whoami` | `$env:USERNAME` |
| who is logged in? | `who`, `who \| cut -d" " -f1 \| sort -u` | `(Get-CimInstance Win32_ComputerSystem).UserName` |
| full name of a user | `finger name`, `getent passwd name` | `Get-LocalUser name` |
| date in a chosen format | `date +%Y-%m-%d` | `Get-Date -Format "yyyy-MM-dd"` |

> **Keys and signals.** Ctrl+C ends a program (signal 2), Ctrl+Z pauses it, Ctrl+D ends the input. `kill` asks politely (15), `kill -9` forces it. `trap 'echo stopped' 2` catches Ctrl+C in a script, and `trap - 2` turns that off.

## 18. Errors

```sh
if ! cp a.txt b.txt 2> /dev/null; then
  echo "copy failed" >&2
  exit 1
fi

mkdir out && cd out     # only if it worked
cd /data || exit 1      # only if it failed
```

```powershell
try {
  Copy-Item a.txt b.txt -ErrorAction Stop
} catch {
  "copy failed: $($_.Exception.Message)"
  exit 1
}

Remove-Item x.txt -ErrorAction SilentlyContinue
```

> **Mistake.** In the shell **0 means success**. In PowerShell, `catch` only sees a normal command error if you add `-ErrorAction Stop`. Make your own error with `throw "message"`.

## 19. Ready scripts

Every script below was tested in Debian `sh` and in Windows PowerShell 5.1.

### Factorial of N

```sh
if [ $# -eq 0 ]; then
  echo "usage: $0 N"; exit 1
fi
f=1
for i in $(seq 1 "$1"); do
  f=$((f * i))
done
echo "$f"
```

```powershell
param([int]$N = -1)
if ($N -lt 0) { "usage: fact.ps1 N"; exit 1 }
$f = 1
for ($i = 2; $i -le $N; $i++) {
  $f *= $i
}
$f
```

### Add all parameters

```sh
s=0
for x in "$@"; do
  s=$((s + x))
done
echo "$s"
```

```powershell
$s = 0
foreach ($x in $args) {
  $s += $x
}
$s
```

### Squares between two numbers, in the right order

```sh
a=$1; b=$2
if [ "$a" -gt "$b" ]; then
  t=$a; a=$b; b=$t
fi
r=""
for x in $(seq "$a" "$b"); do
  r="$r,$((x * x))"
done
echo "${r#,}"      # cut the first comma
```

```powershell
param([int]$a, [int]$b)
if ($a -gt $b) {
  $a, $b = $b, $a
}
$r = $a..$b | ForEach-Object { $_ * $_ }
$r -join ","
```

### Prime number or not

```sh
n=$1; d=2; prime=yes
[ "$n" -lt 2 ] && prime=no
while [ $((d * d)) -le "$n" ]; do
  if [ $((n % d)) -eq 0 ]; then
    prime=no; break
  fi
  d=$((d + 1))
done
echo "$prime"
```

```powershell
param([int]$n)
$prime = "yes"
if ($n -lt 2) { $prime = "no" }
for ($d = 2; $d * $d -le $n; $d++) {
  if ($n % $d -eq 0) {
    $prime = "no"; break
  }
}
$prime
```

### Greatest common divisor

```sh
a=$1; b=$2
while [ "$b" -ne 0 ]; do
  r=$((a % b)); a=$b; b=$r
done
echo "$a"
```

```powershell
param([int]$a, [int]$b)
while ($b -ne 0) {
  $r = $a % $b; $a = $b; $b = $r
}
$a
```

### First N Fibonacci numbers

```sh
n=$1; a=1; b=1
for i in $(seq 1 "$n"); do
  echo "$a"
  t=$((a + b)); a=$b; b=$t
done
```

```powershell
param([int]$n)
$a = 1; $b = 1
for ($i = 1; $i -le $n; $i++) {
  $a
  $a, $b = $b, ($a + $b)
}
```

### Decimal to binary

```sh
n=$1; r=""
while [ "$n" -gt 0 ]; do
  r="$((n % 2))$r"
  n=$((n / 2))
done
echo "${r:-0}"
```

```powershell
param([int]$n)
[convert]::ToString($n, 2)
```

### Roman number to decimal

```sh
s=0; last=0
for c in $(echo "$1" | rev | sed 's/./& /g'); do
  case $c in
    I) v=1 ;;   V) v=5 ;;   X) v=10 ;;
    L) v=50 ;;  C) v=100 ;; D) v=500 ;;
    M) v=1000 ;;
  esac
  if [ "$v" -lt "$last" ]; then s=$((s - v))
  else s=$((s + v)); fi
  last=$v
done
echo "$s"
```

```powershell
param([string]$r)
$v = @{ I = 1; V = 5; X = 10; L = 50
        C = 100; D = 500; M = 1000 }
$s = 0; $last = 0
for ($i = $r.Length - 1; $i -ge 0; $i--) {
  $x = $v["$($r[$i])"]
  if ($x -lt $last) { $s -= $x }
  else { $s += $x }
  $last = $x
}
$s
```

### Multiplication table

```sh
for i in $(seq 1 10); do
  for j in $(seq 1 10); do
    printf "%4d" $((i * j))
  done
  echo
done
```

```powershell
foreach ($i in 1..10) {
  $row = foreach ($j in 1..10) {
    "{0,4}" -f ($i * $j)
  }
  -join $row
}
```

### Empty square of A characters

```sh
n=$1
for y in $(seq 1 "$n"); do
  for x in $(seq 1 "$n"); do
    if [ "$y" -eq 1 ] || [ "$y" -eq "$n" ] ||
       [ "$x" -eq 1 ] || [ "$x" -eq "$n" ]
    then printf "A"
    else printf " "; fi
  done
  echo
done
```

```powershell
param([int]$n)
$full = "A" * $n
$full
for ($y = 2; $y -lt $n; $y++) {
  "A" + " " * ($n - 2) + "A"
}
if ($n -gt 1) { $full }
```

### Odd lines to one file, even lines to another

```sh
[ -f "$1" ] || { echo "no such file"; exit 1; }
n=0
while read -r line; do
  n=$((n + 1))
  if [ $((n % 2)) -eq 1 ]
  then echo "$line" >> odd.txt
  else echo "$line" >> even.txt; fi
done < "$1"
```

```powershell
param([string]$file)
if (-not (Test-Path $file)) {
  "no such file"; exit 1
}
$n = 0
foreach ($line in Get-Content $file) {
  $n++
  if ($n % 2) { $line >> odd.txt }
  else { $line >> even.txt }
}
```

### Largest number in every line

```sh
while read -r line; do
  echo "$line" | tr ' ' '\n' | sort -n | tail -n 1
done < "$1"
```

```powershell
foreach ($line in Get-Content $args[0]) {
  ($line -split "\s+" |
    Measure-Object -Maximum).Maximum
}
```

### Add the numbers in column 2 (word,number,word)

```sh
s=0
while IFS=, read -r a n b; do
  s=$((s + n))
done < "$1"
echo "$s"
```

```powershell
$s = 0
foreach ($line in Get-Content $args[0]) {
  $s += [int]$line.Split(",")[1]
}
$s
```

### Lines of 5 characters without a digit

```sh
grep -v '[0-9]' "$1" | grep -E '^.{5}$'
```

```powershell
Get-Content $args[0] | Where-Object {
  $_ -notmatch "\d" -and $_.Length -eq 5 }
```

### Replace a word only at the start or end of a line

```sh
awk -v old="$2" -v new="$3" '{
  if ($1 == old) $1 = new
  if ($NF == old) $NF = new
  print
}' "$1"
```

```powershell
param($file, $old, $new)
foreach ($line in Get-Content $file) {
  $w = $line.Split(" ")
  if ($w[0] -ceq $old) { $w[0] = $new }
  if ($w[-1] -ceq $old) { $w[-1] = $new }
  $w -join " "
}
```

### First names longer than N letters

```sh
while read -r first rest; do
  if [ ${#first} -gt "$2" ]; then
    echo "$first"
  fi
done < "$1"
```

```powershell
param([string]$file, [int]$n)
foreach ($line in Get-Content $file) {
  $first = $line.Split(" ")[0]
  if ($first.Length -gt $n) { $first }
}
```

### Average word length in a file

```sh
awk '{ for (i = 1; i <= NF; i++) {
         sum += length($i); n++ } }
     END { if (n) print sum / n }' "$1"
```

```powershell
$w = (Get-Content $args[0]) -split "\s+" |
  Where-Object { $_ }
($w | Measure-Object Length -Average).Average
```

### Words that read the same backwards

```sh
while read -r w; do
  l=$(echo "$w" | tr A-Z a-z)
  if [ "$l" = "$(echo "$l" | rev)" ]; then
    echo "$w"
  fi
done < "$1"
```

```powershell
foreach ($w in Get-Content $args[0]) {
  $back = -join $w[($w.Length - 1)..0]
  if ($w -eq $back) { $w }
}
```

### File backwards: last word first

```sh
tac "$1" | awk '{
  for (i = NF; i > 1; i--) printf "%s ", $i
  print $1
}'
```

```powershell
$lines = @(Get-Content $args[0])
[array]::Reverse($lines)
foreach ($line in $lines) {
  $w = $line.Split(" ")
  [array]::Reverse($w)
  $w -join " "
}
```

### How often does each word appear?

```sh
tr -s ' ' '\n' < "$1" | sort | uniq -c |
  sort -k1,1nr -k2 | awk '{ print $2 ": " $1 }'
```

```powershell
(Get-Content $args[0]) -split "\s+" |
  Group-Object |
  Sort-Object @{ e = "Count"; Descending = $true },
    Name |
  ForEach-Object { "$($_.Name): $($_.Count)" }
```

### Read words until "end", then sort them

```sh
read -r w
while [ "$w" != "end" ]; do
  echo "$w"
  read -r w
done | sort
```

```powershell
$list = @()
while (($w = Read-Host) -ne "end") {
  $list += $w
}
$list | Sort-Object
```

### Small menu

```sh
echo "1) add  2) multiply  3) exit"
while read -r c; do
  case $c in
    1) echo $(($1 + $2)) ;;
    2) echo $(($1 * $2)) ;;
    3) exit ;;
    *) echo "wrong choice" ;;
  esac
done
```

```powershell
param([int]$a, [int]$b)
"1) add  2) multiply  3) exit"
while ($true) {
  switch (Read-Host) {
    "1"     { $a + $b }
    "2"     { $a * $b }
    "3"     { exit }
    default { "wrong choice" }
  }
}
```

### Does this user exist?

```sh
for u in "$@"; do
  if getent passwd "$u" > /dev/null
  then echo "$u: found"
  else echo "$u: not found"; fi
done
```

```powershell
foreach ($u in $args) {
  $x = Get-LocalUser $u -ErrorAction Ignore
  if ($x) { "${u}: found" }
  else { "${u}: not found" }
}
```

### Pack files into one script

Run the result on another computer and it creates the files again.

```sh
# sh pack.sh a.txt b.txt > bundle.sh
for f in "$@"; do
  echo "cat > '$f' << 'END_OF_FILE'"
  cat "$f"
  echo "END_OF_FILE"
done
```

```powershell
# .\pack.ps1 a.txt b.txt > bundle.ps1
foreach ($f in $args) {
  "@'"
  Get-Content $f
  "'@ | Set-Content '$f'"
}
```

## 20. Extra: Windows batch files (.bat)

| Task | Batch | Task | Batch |
|---|---|---|---|
| hide the commands | `@echo off` | comment | `rem text` |
| set / use a variable | `set n=5`, `%n%` | calculate | `set /a n=2+3` |
| parameters | `%1` to `%9`, `shift` | jump | `goto done`, `:done` |
| if | `if "%1"=="a" echo yes` | file exists | `if exist f.txt echo yes` |
| loop over a list | `for %%x in (a b c) do echo %%x` | lines of a file | `for /f %%l in (f.txt) do echo %%l` |
