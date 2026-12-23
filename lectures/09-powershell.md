# 09 - PowerShell Basics: Objects, Variables, Arrays and Control Flow

> Summary of lecture 09 of Computer Systems. Not official material.

## Everything is an object
Unlike the Unix shell, which passes **text** through pipes, PowerShell passes **.NET objects**. Each object has **properties** (data) and **methods** (actions).

- `Get-Date | Get-Member` lists the members of the date object; add `-MemberType Method` or `-MemberType Property` to filter.
- `(Get-Date).Month`, `(Get-Date).DayOfWeek` read single properties.
- `"text" | Get-Member` shows the members of a string. Many cmdlets also accept the object as `-InputObject` instead of from the pipe.
- Besides .NET, COM and WMI objects can be used directly, so the whole .NET library is available.

## Basic commands and their aliases
- `Get-Command` (`gcm`) lists commands, e.g. `-Verb Get`; `Get-Help` / `Update-Help` show and download help; `Get-Alias`, `Set-Alias gh Get-Help`.
- `Write-Output` (`echo`) sends objects down the pipe; `Write-Host` writes straight to the console, with colors (`-ForegroundColor`).
- `Get-Process` (`ps`), `Start-Sleep` (`sleep`), `Get-ChildItem` (`dir`, `ls`), `Set-Location` (`cd`), `Get-Location` (`pwd`).

## Drives are more than disks
`Get-PSDrive` lists all **data sources** that look like drives: `C:`, the registry (`HKLM:`, `HKCU:`), `Alias:`, `Env:`, `Variable:`, `Function:`. `cd HKLM:\Software` and then `dir` browses the registry like a folder.

`Get-ChildItem C:\src\* -Include *.c,*.h` lists only C sources and headers.

### Working with files
- `New-Item -ItemType Directory logs` (like `mkdir`); `Copy-Item src dst -Recurse` (`cp`); `Move-Item` (`mv`); `Rename-Item` (`ren`); `Remove-Item` (`rm`, `del`).
- `Get-Item` returns the file, folder or registry key object: `(Get-Item C:\Users).LastWriteTime`. `Test-Path C:\temp` returns True or False.

Parameters are given as `-Name value`; a value can be a number, text or date. F7 or the Up arrow brings back earlier commands. Startup settings go into the **profile** script (the path is in `$PROFILE`, typically `Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1`).

## Variables
> **Definition.** A variable is written with `$` both when assigned and when used: `$city = "Rome"`. Several statements on one line are separated by `;`.

If no type is given, PowerShell picks one from the value; a type in brackets forces it.

Common types: `[int]` (32-bit integer), `[byte]` (0-255), `[bool]` (`$true`/`$false`), `[char]` (one 16-bit Unicode character), `[string]`, `[single]`/`[double]` (floating point), `[datetime]`.

> **Example (casting).** `[int]$k = 2.7` stores 3 (rounded). `[string]65` is the text "65", `[string][char]65` is "A", `[int]"65"` is the number 65. `[int]$x = "abc"` is an error.

Variables can also be managed with cmdlets: `Set-Variable -Name max -Value 10 -Option Constant` (a constant; `-Description` adds a note), `Get-Variable max`, `Clear-Variable` (keeps the variable, empties it), `Remove-Variable` (deletes it).

### Scope
A variable is visible in the scope where it was created and in child scopes (scripts and functions called from there); a local variable with the same name hides the outer one.

- Prefixes: `$global:x` (everywhere), `$script:x` (whole script file), `$local:x` (current scope and children), `$private:x` (current scope only).
- `Get-Variable x -Scope 1` reads the parent's `x` (0 = current, 1 = parent, 2 = grandparent).
- Environment variables live in the `Env:` drive: `$env:USERNAME`, `$env:Path += ";D:\tools"`.

## Operators
- Arithmetic `+ - * / %` work directly; no `expr` needed: `$a = 6 * 7` is 42.
- Assignment `= += -= *= /= %=`, increment `$i++`, `$i--`.
- Bit operators `-band -bor -bxor -bnot -shl -shr`.
- .NET static members with `::`: `[math]::Pi`, `[math]::Sqrt(2)`, `[datetime]::Now`, `[convert]::ToInt32("ff", 16)` = 255.

> **Rule (mixed types).** The **left** operand decides. `"7" + 3` is the string "73"; `7 + "3"` is the number 10; `"ab" * 3` is "ababab"; `3 * "ab"` is an error because "ab" cannot become a number.

The call operator `&` runs a command stored in a string: `$c = "Get-Date"; & $c`.

## Strings and substitution
- Double quotes substitute variables: `"I live in $city"`. Use braces to end the name: `"${city}s"`. Use `$( )` for expressions: `"Sum: $(2 + 3)"`.
- Single quotes are literal: `'costs $5'`.
- The escape character is the **backtick**; it also continues a line. In a regex, the escape is still `\`.
- There is no special syntax for command substitution: `$files = dir` stores the result objects.
- No input redirection `<` or here documents; instead **here-strings** span several lines:

```
$t = @"
Hello $city
second line
"@          # variables substituted
$u = @'
$city stays literal
'@
```

## Arrays and hashtables
- Array: `$f = "red","green","blue"` or `@("red","green","blue")`; `@()` is an empty array. Index from 0: `$f[1]` is green, `$f[0..1]` a slice, `$f[-1]` the last element.
- `$f.Length` (or `.Count`) gives the size; `$f += "black"` appends (creates a new array); `$a + $b` concatenates. Elements can themselves be arrays: `$m = @(1,@(2,3)); $m[1][0]` is 2.
- Operators on arrays **filter**: `1,2,3,4 -lt 3` gives 1,2; `1,2,3,4 -ne 3` gives 1,2,4; `1,2,3 -contains 2` is True (also `-notcontains`). `-join` and `-split` (`-csplit` case-sensitive) convert between arrays and strings: `"a,b" -split ","`.
- Hashtable (associative array): `$h = @{a=1; b=2}`; read `$h.a` or `$h["a"]`; set `$h["a"] = 10`; add `$h += @{c=3}`.
- .NET collections: `$l = [System.Collections.ArrayList](5,3,8)`, then `$l.Add(1)`, `$l.Insert(0,9)`, `$l.Contains(3)`, `$l.Sort()`.

## Conditions and branches
> **Rule (comparison).** `-eq -ne -gt -ge -lt -le`; logic `-and -or -xor -not` (or `!`). String comparison ignores case by default; `-ceq` is case-sensitive, `-ieq` explicitly insensitive. `-like` uses wildcards (`* ? [ ]`), `-match` uses regular expressions.

> **Mistake.** `>` and `<` are redirection, not comparison: `if ($a > 5)` writes `$a` into a file named 5. Use `-gt`.

```
$n = Read-Host "Number"
if ([int]$n -gt 10) { "big" }
elseif ([int]$n -eq 10) { "ten" }
else { "small" }

switch ($fruit) {
  "apple" { "red or green" }
  "kiwi"  { "brown outside" }
  default { "unknown: $fruit" }
}
```
`switch` needs no `break` after each case (but every matching case runs; `break` stops after the first).

## Loops
- `for ($i = 0; $i -lt 5; $i++) { $i }` - braces are always required.
- `foreach ($x in $list) { ... }` statement.
- `while (cond) { }`, `do { } while (cond)` (body runs at least once), `do { } until (cond)` (repeats while the condition is **false**).
- `ForEach-Object` (alias `foreach` or `%`) in a pipeline, with optional `-Begin`, `-Process`, `-End` blocks, like awk's BEGIN/END:

```
Get-Process | ForEach-Object `
  -Begin   { "start" } `
  -Process { Write-Host $_.Name -ForegroundColor Green } `
  -End     { "done" }
```
The backtick at the end of a line continues the command; `$_` is the current pipeline object.

## Scripts that read the pipeline
A script (or function) can have the same three blocks: `begin { }` runs once before any input, `process { }` runs once **per incoming object** (available as `$_`), `end { }` runs once at the end. `$args` holds the script's arguments. Example: `1..3 | .\show.ps1` runs `process` three times.

## In one minute
- Pipes carry objects; `Get-Member` shows properties and methods.
- Cmdlets are Verb-Noun with Unix/DOS aliases; drives include the registry, env, alias, variable.
- `$name = value`; types by inference or `[type]` casts; scopes global/script/local/private.
- Left operand decides mixed arithmetic; `"7"+3` = "73", `7+"3"` = 10.
- Double quotes substitute, single quotes do not; here-strings `@" "@`, `@' '@`.
- Arrays `@()`, index from 0, comparison operators filter arrays; hashtables `@{k=v}`.
- Comparisons are `-eq -lt -like -match`, never `>` or `<`.
- Loops: `for`, `foreach`, `while`, `do-while`, `do-until`, `ForEach-Object` with begin/process/end.
