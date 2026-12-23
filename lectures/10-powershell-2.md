# 10 - PowerShell: Functions, Pipelines and Administration

> Summary of lecture 10 of Computer Systems. Not official material.

## Functions
```
function Get-Power($base, $exp = 2) {
  $r = 1
  for ($i = 0; $i -lt $exp; $i++) { $r *= $base }
  return $r
}
Get-Power 3        # 9  (default exponent)
Get-Power 2 10     # 1024
```
- A function must be **defined before it is called** in the script.
- `return` ends the function and hands back a value.
- After external programs, `$LASTEXITCODE` holds their exit code; `$?` tells (True/False) whether the last command succeeded.

> **Mistake.** Arguments are separated by **spaces**, not commas. `Get-Power(2,10)` passes **one** argument, the array 2,10. `Get-Power(5)` happens to work because it is a single value.

> **Mistake.** Every value a function produces and does not capture becomes part of its output, not just the `return` value. Discard unwanted output with `| Out-Null` or `$null = ...`.

### Parameter syntax
Parameters can be declared after the name or in a `param()` block at the top of the body; both are equivalent, `param()` is the usual style for longer functions and scripts.

```
function Find-BigFile {
  param(
    [string] $Path = ".",
    [int]    $MinSize = 1MB,
    [Parameter(Mandatory = $true)] [string] $Filter
  )
  Get-ChildItem $Path -Filter $Filter -Recurse |
    Where-Object { $_.Length -gt $MinSize }
}
```
- **Default values** like in C#: `$Path = "."`.
- **Mandatory** parameters: `[Parameter(Mandatory=$true)]`; PowerShell asks for the value if it is missing (older trick: `$x = $(throw "x needed")`).
- **Extra arguments** not bound to a parameter land in the automatic array `$args`.
- Size suffixes `KB`, `MB`, `GB` are numbers: `1MB` = 1048576.

### Passing arguments
For `function Show-Car($Brand, $Year, $Color)`:
- by **position**: `Show-Car Volvo 2019 blue`
- by **name**: `Show-Car -Brand Volvo -Color blue` (`$Year` stays empty); names may be shortened as long as they are unique: `-B Volvo -C blue`
- mixing both works but is hard to read; avoid it.

### Scopes and dot-sourcing
Functions can be nested; an inner function and the local variables of a function are invisible from outside. Calling with a **dot** in front, `. Outer` or `. .\lib.ps1`, runs the code in the **caller's scope**, so its functions and variables stay defined afterwards (the same idea as `. file` in the Unix shell). Use it on purpose only, because it can overwrite your own variables.

## Script parameters
A `.ps1` file takes arguments just like a function:
- without declarations they are in `$args`: `foreach ($a in $args) { "arg: $a" }`
- with `param($x, $y)` as the **first statement** of the script they are bound by position or name: `.\calc.ps1 3 4` or `.\calc.ps1 -y 4 -x 3`
- both can be combined: arguments beyond the declared ones remain in `$args` (`$args.Count` tells how many).

The format operator `-f` builds strings: `"{0} has {1} items" -f $name, $n`.

## Useful automatic variables
`$_` (or `$PSItem`) current pipeline object; `$?` success of the last command; `$LASTEXITCODE` exit code of the last external program; `$HOME` home folder; `$^` / `$$` first / last token of the previous line; `$Host` the hosting program (not the computer name); `$MyInvocation` details of the current call; `$PSHOME` install folder; `$PROFILE` profile script path.

## Providers and drives
**Providers** expose different data stores (FileSystem, Registry, Environment, Alias, Function, Variable, Certificate) as **drives** (`C:`, `HKCU:`, `HKLM:`, `Env:`, `Alias:`, `Function:`, `Variable:`, `Cert:`). `Get-PSProvider` and `Get-PSDrive` list them; `Set-Location Alias:` switches, and `Get-ChildItem` (`dir`) then lists whatever that store contains.

## Redirection and files
- `"line" > out.txt` creates/overwrites, `>>` appends (creates the file if missing), `2>` redirects errors: `Remove-Item nothing.txt 2> $null`.
- `> $null` or `| Out-Null` throws output away (like `/dev/null`).
- There is **no** `<` input redirection; read files with `Get-Content` (aliases `cat`, `type`).
- `Set-Content` writes (replaces), `Add-Content` appends, `Get-Content` reads.

> **Mistake.** `dir | Set-Content list.txt` writes only the file **names**, because `Set-Content` turns each object into a plain string. To save the table as shown on screen use `dir | Out-File list.txt` or `dir | Out-String | Set-Content list.txt`.

Other outputs: `Out-Printer`; `Export-Csv` / `Import-Csv` and `Export-Clixml` / `Import-Clixml` save objects and load them back as objects.

## Pipeline tools
- **Where-Object** keeps objects whose script block is true (the PowerShell counterpart of `grep`): `dir | Where-Object { -not $_.PSIsContainer }` keeps only files (newer versions: `dir -File`).
- **ForEach-Object** runs a block per object: `dir -Recurse -File | ForEach-Object { "$($_.Name): $($_.Length) bytes" }`.
- **Sort-Object** `[property]` with `-Descending`, `-Unique`, `-CaseSensitive`; without a property it sorts by the default (for files: name, ascending, case-insensitive).
- **Select-Object** picks properties or items: `Get-Process | Select-Object Name, Id -First 5`; `-Last`, `-Unique`. A **calculated property** is a hashtable: `Select-Object Name, @{Name="MB"; Expression={ $_.WS / 1MB }}`.
- **Measure-Object** computes statistics of one property: `dir | Measure-Object Length -Sum -Average -Maximum -Minimum`; for text `Get-Content f.txt | Measure-Object -Line -Word -Character`.

> **Example.** Five largest files below the current folder: `dir -Recurse -File | Sort-Object Length -Descending | Select-Object Name, Length -First 5`.

### Regular expressions
`-match` uses regex (same symbols as in Unix: `. [ ] ^ $ * + ? \`), `-like` uses simple wildcards.

- `dir -Recurse | Where-Object { $_.Name -match "\.(xml|xls)$" }` finds XML and XLS files.
- `Get-Process | Where-Object { $_.Name -like "s*" }` names starting with s.
- On an array, `-match` returns the matching elements: `(Get-Content notes.txt) -match "colou?r"`.

> **Mistake.** `-match "s*"` matches **everything** (zero or more s). Wildcard `s*` and regex `s*` mean different things; the regex for "starts with s" is `^s`.

## Processes, jobs and remote commands
- `Get-Process | Where-Object { $_.Handles -gt 500 }`; stop with `Stop-Process` or the object's method `$p.Kill()`. Add `-WhatIf` to see what **would** happen without doing it.
- Background **jobs** (since v2): `Start-Job -ScriptBlock { Start-Sleep 10 }`, `Get-Job`, `Receive-Job -Id n` (fetch output), `Stop-Job`, `Remove-Job`.
- **Remoting:** enable once with `Enable-PSRemoting -Force` (admin), then `Invoke-Command -ComputerName srv1 -ScriptBlock { Get-Service }` or inside a `PSSession`.
- **Services:** `Get-Command -Noun Service` lists `Get-`, `Start-`, `Stop-`, `Restart-`, `Suspend-`, `Resume-`, `Set-` and `New-Service`.
- **Credentials:** `$c = Get-Credential` asks for user and password and returns a PSCredential object (the password is a SecureString, not plain text); pass it to cmdlets: `Get-WmiObject Win32_DiskDrive -ComputerName srv1 -Credential $c`.

## Extending PowerShell
- **Snap-ins** (v1) are compiled binaries that must be installed first (`Get-PSSnapin`, `Add-PSSnapin`). **Modules** (from v2) bundle functions, aliases and variables, often as plain script; `Get-Module -ListAvailable`, search path `$env:PSModulePath`.
- **Own script module:** save functions in `Name.psm1` inside a folder of the **same name** under `Documents\WindowsPowerShell\Modules`, then `Import-Module Name`.
- **WMI** gives hardware and system data: `Get-WmiObject -List`, `Get-WmiObject Win32_NetworkAdapter` (newer: `Get-CimInstance`).
- **Active Directory:** via ADSI in v1 (`[ADSI]"LDAP://dc=example,dc=com"`), via the `ActiveDirectory` module since Server 2008 R2. IIS, Exchange and SQL Server ship their own modules too.

## Worked example: a packing script
The shell packing idea works with here-strings. The script prints, for every file, a command that writes the content back:

```
# pack.ps1   usage: .\pack.ps1 a.txt b.txt > bundle.ps1
foreach ($f in $args) {
  "Write-Host 'unpacking $f'"
  "@'"
  Get-Content $f
  "'@ | Set-Content $f"
}
```
Running `.\bundle.ps1` recreates the files. The single-quoted here-string keeps `$` inside the packed files literal.

## In one minute
- `function Name($a, $b = 1) { ... }` or a `param()` block; call with spaces: `Name 1 2`, not `Name(1,2)`.
- Arguments by position or `-Name`; `[Parameter(Mandatory=$true)]`; extras in `$args`.
- Dot-sourcing (`. .\file.ps1`) keeps definitions in the caller's scope.
- Providers turn registry, env, aliases and variables into drives.
- `>`, `>>`, `2>`, `$null`; no `<`; `Get/Set/Add-Content`, `Out-File`, `Export-Csv`.
- Pipeline workhorses: `Where-Object`, `ForEach-Object`, `Sort-Object`, `Select-Object`, `Measure-Object`.
- `-like` = wildcards, `-match` = regex.
- Jobs, remoting (`Invoke-Command`), services, credentials, modules, WMI, AD.
