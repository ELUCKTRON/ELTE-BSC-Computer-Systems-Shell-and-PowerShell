# 12 - PowerShell Practice: Random Data, Files, Processes, Errors and Regex

> Summary of exercise sheet 12 of Computer Systems (Shell and PowerShell). Not official material.

## Overview
The last sheet combines everything into practical admin scripts. New pieces: `Get-Random`, `Start-Process`/`Stop-Process`, file dates and sizes, `try`/`catch`/`throw`/`trap`, `-ErrorAction` and the `-match` regex operator.

## Random passwords for a list of IDs (task a)
> **Method.** Build a character pool, pick N random characters with `Get-Random`, join them, and write `id password` per line.

```
$file = Read-Host "ID file"; $n = [int](Read-Host "length")
$pool = [char[]]"abcdefghijklmnopqrstuvwxyz0123456789"
foreach ($id in Get-Content $file) {
    $pw = -join (1..$n | ForEach-Object { Get-Random -InputObject $pool })
    "$id $pw" >> passwords.txt
}
```

## Sorting files into folders by extension (task b)
For each extension given as an argument, create the folder if needed and copy the matching files into it.

```
foreach ($ext in $args) {
    if (-not (Test-Path $ext)) { New-Item -ItemType Directory $ext | Out-Null }
    Copy-Item "*.$ext" $ext
}
# .\sortfiles.ps1 jpg txt html
```

## Starting and stopping processes (task c)
> **Rule.** `Start-Process name` launches a program; `Stop-Process -Name name` (or `-Id`) ends it, like `kill`. `Get-Process` lists processes, like `ps`.

```
$mode = $args[0]
foreach ($p in $args[1..($args.Count - 1)]) {
    if ($mode -eq "start") { Start-Process $p } else { Stop-Process -Name $p }
}
# .\proc.ps1 start notepad calc
```

## Filtering files by date and size (tasks d-f)
> **Rule.** File objects carry `LastWriteTime` (a date) and `Length` (bytes). Dates compare with `-ge`/`-lt`; `(Get-Date).AddDays(-n)` is "n days ago".

```
$day = [datetime]$args[0]
Get-ChildItem -File | Where-Object { $_.LastWriteTime.Date -eq $day.Date }
Get-ChildItem -File | Where-Object { $_.Length -lt $args[0] -and $_.LastWriteTime -ge $day }
(Get-ChildItem -Recurse -File | Measure-Object Length -Sum).Sum   # folder size, full depth
```

## Error handling (tasks g, h)
> **Definition.** `try { ... } catch { ... }` runs the catch block when a terminating error occurs in the try block; `$_` there is the error. `throw "msg"` raises your own error. `trap { ... }` is a script-wide handler, the PowerShell counterpart of the shell's `trap`.

```
if ($args.Count -ne 2) { "need two numbers"; exit }
try {
    $r = [int]$args[0] / [int]$args[1]   # integer division by 0 throws
    "result: $r"
} catch {
    "cannot divide: $($_.Exception.Message)"
}
```

> **Pitfall.** With floating-point numbers, `5.0 / 0` does not throw; it returns infinity. The exception only comes from integer (or decimal) division, so cast the operands, or check for zero before dividing.

> **Rule (-ErrorAction).** Every cmdlet accepts `-ErrorAction`: `SilentlyContinue` hides the error and goes on, `Stop` turns it into a terminating error that `catch` can see.

Deleting every file named in a list, ignoring missing ones:

```
Get-Content list.txt | ForEach-Object { Remove-Item $_ -ErrorAction SilentlyContinue }
```

## Regular expressions with -match (tasks i-k)
> **Rule.** `$text -match "pattern"` returns `$true` or `$false` using .NET regex (case-insensitive by default); `-like` uses simple wildcards (`*`, `?`) instead.

An ID format of exactly 7 letters or digits is `^[a-z0-9]{7}$`.

```
param($src, $dst, $part)
foreach ($l in Get-Content $src) {
    if ($l -notmatch '^[a-z0-9]{7}$') { throw "bad ID: $l" }
    if ($l.Contains($part)) { $l >> $dst }
}
```

> **Example.** `"ab12cd3" -match '^[a-z0-9]{7}$'` is true; `"ab12"` and `"ab12cd3x"` are false because the anchors demand exactly seven characters.

One folder per ID with a readme copied in (task k) puts the three checks in order: the readme exists (`Test-Path`), the line has the ID format (`-match`), and the folder is new (`-not (Test-Path $id)`); only then `New-Item` and `Copy-Item`.

## Methods
- Random data: `Get-Random -InputObject`, `-join`, ranges `1..$n`.
- File batches: loop over `$args`, `Test-Path`, `New-Item -ItemType Directory`, wildcard `Copy-Item`.
- Processes: `Start-Process`, `Stop-Process -Name/-Id`, `Get-Process`.
- File properties in `Where-Object`: `LastWriteTime`, `Length`; totals with `Measure-Object -Sum`.
- Errors: `try`/`catch`, `throw`, `trap`, `-ErrorAction SilentlyContinue | Stop`.
- Validation: `-match` / `-notmatch` with anchored regex such as `^[a-z0-9]{7}$`.
