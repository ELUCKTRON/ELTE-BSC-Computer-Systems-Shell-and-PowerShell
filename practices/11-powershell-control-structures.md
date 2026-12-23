# 11 - PowerShell: Control Structures, Parameters, Functions and Files

> Summary of exercise sheet 11 of Computer Systems (Shell and PowerShell). Not official material.

## Control structures
PowerShell uses C-like syntax: conditions in round brackets, bodies in curly braces.

| PowerShell | Unix shell |
|---|---|
| `if (...) {...} elseif (...) {...} else {...}` | `if/elif/else/fi` |
| `switch (value) { pattern {...} default {...} }` | `case ... esac` |
| `for (init; cond; step) {...}` | C-style counting loop |
| `foreach (item in collection) {...}` | `for v in list` |
| `while (...) {...}`, `do {...} while (...)` | `while`, body runs at least once |

> **Rule.** Comparison operators are words: `-eq -ne -lt -le -gt -ge`; logic is `-and -or -not`; `%` is the remainder.

## Parameters three ways (tasks a-c)
Factorial of N, first with `$args`, then with named and finally with mandatory parameters.

```
# 1) $args with a check
if ($args.Count -eq 0) { "usage: fact.ps1 N"; exit }
$f = 1; for ($i = 2; $i -le $args[0]; $i++) { $f *= $i }; $f

# 2) named, typed parameter - must be the first statement of the script
param([int]$N)

# 3) mandatory: PowerShell asks for N if it is missing
param([Parameter(Mandatory=$true)][int]$N)
```

> **Example.** `.\fact.ps1 -N 5` and `.\fact.ps1 5` both print 120; with the mandatory version, `.\fact.ps1` alone prompts for N.

Summing any number of arguments (task e): `$s = 0; foreach ($x in $args) { $s += $x }; $s`.

## Prime test, as a function (tasks d, f, i, j)
> **Method.** $n$ is prime if $n \ge 2$ and no $d$ with $2 \le d \le \sqrt{n}$ divides it, i.e. `$n % $d` is never 0.

```
function Test-Prime([int]$n) {
    if ($n -lt 2) { return $false }
    for ($d = 2; $d * $d -le $n; $d++) {
        if ($n % $d -eq 0) { return $false }
    }
    return $true
}
$lo = [int](Read-Host "from"); $hi = [int](Read-Host "to")
for ($k = $lo; $k -le $hi; $k++) { if (Test-Prime $k) { $k } }
```

> **Mistake.** Functions are called like cmdlets, with spaces and no commas: `Test-Prime 7`, or `Add 2 3`. Writing `Add(2, 3)` passes one array argument.

> **Mistake.** `Read-Host` always returns a string. Without the `[int]` cast, `"7" + 1` gives `"71"`, and comparisons are done alphabetically.

## Quadratic equation with .NET math (tasks g, h)
> **Formula.** For $ax^2+bx+c=0$ with $D=b^2-4ac$: if $D>0$ there are two roots $x_{1,2}=\frac{-b\pm\sqrt{D}}{2a}$, if $D=0$ one root $-\frac{b}{2a}$, if $D<0$ no real root.

```
param([double]$a, [double]$b, [double]$c)
$D = $b * $b - 4 * $a * $c
if ($D -lt 0) { "no real root" }
elseif ($D -eq 0) { -$b / (2 * $a) }
else { (-$b + [Math]::Sqrt($D)) / (2 * $a); (-$b - [Math]::Sqrt($D)) / (2 * $a) }
```

> **Example.** $a=1, b=-5, c=6$: $D=25-24=1$, roots $(5\pm1)/2$, i.e. 3 and 2.

> **Note.** `[Math]::Sqrt()`, `[Math]::Pow()`, `[Math]::Abs()` are static .NET methods; the `[Type]::Method()` syntax gives access to the whole .NET library. For the keyboard version, cast each `Read-Host` result with `[double]`.

## Files (tasks k-o)
> **Rule.** `Test-Path file` checks existence (like `test -f`); `Get-Content` gives an array of lines, so indexes and `.Length` work on it.

Odd and even lines into two files:

```
if (-not (Test-Path $args[0])) { "no such file"; exit }
$lines = Get-Content $args[0]
for ($i = 0; $i -lt $lines.Length; $i++) {
    if ($i % 2 -eq 0) { $lines[$i] >> odd.txt } else { $lines[$i] >> even.txt }
}
```

(Index 0 is line 1, so even indexes are the odd-numbered lines.)

Other file tasks and the string method that solves each:

- Decode `ann at mail dot example dot org`: `$l.Replace(" at ", "@").Replace(" dot ", ".")`, then `Tee-Object result.txt` to show and save. If no argument is given, ask with `Read-Host`.
- Lines in reverse order: loop the array from `$lines.Length - 1` down to 0 (or `[array]::Reverse($lines)`).
- Characters of a line backwards: `$c = $l.ToCharArray(); [array]::Reverse($c); -join $c`.
- Reorder three words: `$w = $l.Split(" "); "$($w[2]) $($w[1]) $($w[0])"`.

## Writing a filter (task p)
> **Rule.** Inside a script, `$input` holds whatever was piped in, like `cat` reading stdin in a Unix filter.

```
# rev3.ps1
foreach ($l in $input) { $w = $l.Split(" "); "$($w[2]) $($w[1]) $($w[0])" }
# use:  Get-Content words.txt | .\rev3.ps1
```

## Methods
- Branches and loops with `if`, `switch`, `for`, `foreach`, `while`, `do-while`; word operators `-eq -lt -and`.
- Parameters: `$args`, `param([int]$N)`, `[Parameter(Mandatory=$true)]`.
- Functions: `function Name([type]$p) { ... return ... }`, called with spaces.
- Input with `Read-Host` plus casts `[int]`, `[double]`.
- .NET: `[Math]::Sqrt()`, string `.Split()`, `.Replace()`, `.Substring()`, `[array]::Reverse()`.
- Files: `Test-Path`, `Get-Content` as an array, `>>` or `Tee-Object` for output; `$input` for filters.
