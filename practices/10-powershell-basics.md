# 10 - PowerShell Basics: Commands, Pipeline, Variables

> Summary of exercise sheet 10 of Computer Systems (Shell and PowerShell). Not official material.

## What is different from the Unix shell
PowerShell is the Windows scripting shell. Commands are called *cmdlets* and are named `Verb-Noun`; names are not case-sensitive. Redirection (`>`, `>>`) and pipes work as in Unix, but a pipe passes **objects** with properties and methods, not lines of text. Many Unix names (`ls`, `cd`, `cat`, `pwd`) exist as aliases.

> **Note.** Scripts (`.ps1`) are blocked by default. Run once as administrator: `Set-ExecutionPolicy RemoteSigned`. The ISE (or VS Code) gives completion while typing.

## Base commands (tasks a-k)

| Cmdlet | Unix equivalent |
|---|---|
| `Get-Help`, `Get-Command` | `man`, list of commands |
| `Get-ChildItem` | `ls` |
| `Set-Location`, `Get-Location` | `cd`, `pwd` |
| `Push-Location`, `Pop-Location` | remember and return to a folder |
| `New-Item` | `mkdir`, `touch` |
| `Copy-Item`, `Rename-Item`, `Remove-Item` | `cp`, `mv`, `rm` |
| `Get-Content` | `cat` |
| `Write-Host`, `Write-Output` | `echo` |

> **Rule (Write-Host vs Write-Output).** `Write-Output` sends objects into the pipeline, so they can be redirected or piped; `Write-Host` writes straight to the console (and supports `-ForegroundColor`), so `> file` does not capture it.

```
New-Item -ItemType Directory work
Set-Location work
Write-Host "hi" -ForegroundColor Green
Write-Output "hello" > hello.txt
Get-Content hello.txt
Push-Location; Set-Location C:\; Pop-Location   # back in work
```

## Filtering the pipeline (tasks l-s)

| Cmdlet | Purpose (Unix idea) |
|---|---|
| `Format-Table`, `Format-List` | display as columns or as a list |
| `Sort-Object` | `sort` |
| `Where-Object` | keep objects matching a condition |
| `Select-Object` | pick properties, or `-First`/`-Last` (`head`/`tail`) |
| `Select-String` | `grep` in text |
| `Measure-Object` | `wc` (count, sum, average) |
| `Tee-Object` | `tee` |
| `Get-Member` | show an object's properties and methods |

> **Notation.** Inside `Where-Object { ... }` the current object is `$_`.

```
Get-ChildItem | Sort-Object Length
Get-ChildItem | Where-Object { $_.Extension -eq ".txt" }   # or Get-ChildItem *.txt
(Get-ChildItem | Measure-Object).Count
Get-Content notes.txt | Select-String "apple"
Get-Date | Get-Member
Get-ChildItem | Select-Object Name, Length
```

> **Mistake.** Comparison in PowerShell uses `-eq`, `-lt`, `-gt` (as in `test`), never `==` or `<`; `>` would redirect into a file.

## Variables (tasks t, u)
> **Rule.** `$name = value` sets a variable (spaces allowed), `$name` reads it. `Get-Variable` lists them (like `set`), `Get-ChildItem Env:` lists the environment (like `env`).

- `@()` is an empty array, `$a[0]` its first element, `$a.Length` its size.
- `@{ key = value; ... }` is a hash table (associative array), read with `$h["key"]` or `$h.key`.
- `Get-Content` returns an array of lines, so `$f[0]` is the first line.

```
$d = Get-Date;  $d.Year
$f = Get-Content notes.txt;  $f[0]
$colour = @{ red = "rot"; blue = "blau"; green = "gruen" }
$colour["blue"]          # blau
```

## First scripts (tasks v-aa)
> **Rule.** `$args` is the array of unnamed arguments, `$args.Length` (or `.Count`) their number. Arithmetic is evaluated directly, with no `expr` and no backticks.

```
# add.ps1
$args[0] + $args[1]           # .\add.ps1 4 5  -> 9
# lines.ps1
(Get-Content $args[0]).Length
# words.ps1 - second word of every line
foreach ($l in Get-Content $args[0]) { $l.Split(" ")[1] }
# chars.ps1 - characters 2..5 of every line
foreach ($l in Get-Content $args[0]) { $l.Substring(1, 4) }
```

> **Pitfall.** `Substring(start, length)` counts from 0, so "positions 2 to 5" is `Substring(1, 4)`; it throws an error on lines shorter than 5 characters.

> **Note.** Arguments typed on the command line that look like numbers arrive as numbers, so `+` adds them; values read from a file or `Read-Host` are strings and must be cast (`[int]$x`).

## Methods
- Translate each Unix command to its `Verb-Noun` cmdlet; check with `Get-Help` and `Get-Command`.
- Pipe objects, then `Where-Object` / `Sort-Object` / `Select-Object` / `Measure-Object`.
- Inspect any object with `Get-Member` and use its properties (`.Year`, `.Length`).
- Arrays `@()`, hash tables `@{}`, file contents as an array of lines.
- Scripts: `$args`, direct arithmetic, string methods `.Split()` and `.Substring()`.
