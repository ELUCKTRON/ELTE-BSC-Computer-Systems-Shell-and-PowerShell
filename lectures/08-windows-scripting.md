# 08 - Scripting on Windows: Batch, WSH and a First Look at PowerShell

> Summary of lecture 08 of Computer Systems. Not official material.

## From DOS to Windows
- 86-DOS (a CP/M clone) was bought by Microsoft in 1981 and sold as **MS-DOS** / PC DOS.
- Windows started in the mid-1980s as a graphical layer on top of DOS.
- **Windows NT** (1993) was a new 32-bit system; Windows 95 and NT 4.0 followed; today's versions (Windows 10 from 2015 on) descend from NT.

Windows is mainly used through the GUI (Start menu, taskbar, desktop), but there is also a command window, `cmd`. Every installed program can be started from it if its folder is in `PATH`. On Windows `PATH` has two parts: the **system path** and the **user path**, joined together.

## Script types on Windows
Scripts mainly help with administration, just like on Unix. Three generations:
1. **Batch files** (`.bat`), inherited from DOS.
2. **Windows Script Host** (WSH) with VBScript or JScript.
3. **PowerShell**, the current tool.

## Batch files
A batch file is a text file of commands run one after another by `cmd`. It is case-insensitive.

| Element | Syntax |
|---|---|
| comment | `rem text` (or `::`) |
| hide command echo | `@echo off` |
| print | `echo text` |
| run another batch and come back | `call other.bat` |
| set / read a variable | `set n=5`, then `%n%` |
| list all variables | `set` |
| parameters | `%0` = script name, `%1` ... `%9`; `shift` moves them left |
| label / jump | `:done`, `goto done` |

> **Rule (if).** `if [not] condition command`. Conditions: `errorlevel n` (true if the last exit code is **greater than or equal to** n), `"%a%"=="5"` (string comparison), `exist file`.

> **Mistake.** `if errorlevel 1` is also true for exit code 3. To test for exactly one value, check from the highest down, or use `if %errorlevel%==1`.

> **Rule (for).** `for %%v in (list) do (commands)`. Inside a batch file the loop variable needs **two** percent signs; typed directly at the prompt it needs one (`%v`). `for /f %%v in (file.txt) do ...` reads a file line by line and takes the first word of each line.

```
@echo off
rem greet everyone given as parameter, then list the first word of each line
for %%n in (%*) do (
  echo Hello %%n
)
for /f %%w in (list.txt) do echo %%w
if not exist out\ mkdir out
```

**autoexec.bat** used to hold commands run automatically at startup. Today this is done with **Group Policy** (`gpedit.msc`): computer startup/shutdown scripts and user logon/logoff scripts.

Batch is weak: no real data types, clumsy arithmetic and string handling, few control structures. Hence the newer tools.

## Windows Script Host (WSH)
- Came with Windows 2000 (the language itself appeared earlier as the Office macro language); Office macros still use the same VBA family.
- Files with extension `.vbs` (VBScript) or `.js` (JScript); run by double-click or from the command line (`cscript file.vbs`).
- Object model with the root object `WScript`; e.g. `WScript.Echo "Hi"` prints a message.

## PowerShell overview
> **Definition.** PowerShell is Microsoft's object-oriented shell and scripting language built on the **.NET Framework** (first released around 2006 on .NET 2.0). It replaces batch, VBScript and WSH. Its commands are called **cmdlets**.

- Included in Windows since Windows 7 / Server 2008 R2 (v2.0); v3.0 came with Windows 8, v4.0 with 8.1, v5.0 with Windows 10; older systems can update via the Windows Management Framework. Check the version with `$PSVersionTable`.
- Use: system administration first of all, but it is a general scripting environment.
- The **core** is part of every Windows; products such as SQL Server, IIS or Exchange add their own **modules** with extra cmdlets.
- Two hosts: the console window (similar to `cmd`) and the graphical **ISE** (Integrated Scripting Environment) with editor, colors and fonts settings, and a debugger.

### Debugging in the ISE
- F9 toggles a breakpoint, F5 runs the script; usual step over / step into.
- Breakpoints set in the ISE work only when the script is run from the ISE.
- While stopped you can inspect variables, including automatic ones: `$Args` (unbound arguments), `$Input` (pipeline input), `$_` (current pipeline object), `$MyInvocation` (info about the call), `$PSBoundParameters` (parameters that were passed).

### Execution policy
> **Rule.** By default Windows clients do not allow scripts to run (`Restricted`). `Get-ExecutionPolicy` shows the setting; `Set-ExecutionPolicy RemoteSigned -Scope CurrentUser` changes it.

| Policy | Effect |
|---|---|
| Restricted | no scripts at all (default on clients) |
| AllSigned | only scripts signed by a trusted publisher |
| RemoteSigned | local scripts run; downloaded ones must be signed |
| Unrestricted | everything runs; asks before running downloaded scripts |
| Bypass | everything runs, no questions |

`-Scope` can be `Process`, `CurrentUser` or `LocalMachine`; changing `LocalMachine` needs a console started with "Run as administrator".

### Running scripts
- Script files end in `.ps1`. The current folder is not searched automatically, so call it with a path: `.\tool.ps1` or `C:\scripts\tool.ps1`.
- A path with spaces must be quoted and started with the call operator: `& "C:\my scripts\tool.ps1"`.
- From `cmd` or a shortcut: `powershell -ExecutionPolicy Bypass -File tool.ps1`; a single command: `powershell -NoExit -Command "& {Get-Date}"` (`-NoExit` keeps the window open).

### The command line
- A bare word is treated as a command: typing `hello` gives "term not recognized". A quoted string or a number is simply a value and is printed: `"hello"` prints hello, `42` prints 42.
- Cmdlets are named **Verb-Noun** (`Get-Command`, `Set-Location`); originally mainly Get- and Set- families, now many verbs. Familiar names like `echo`, `dir`, `ls` exist as aliases.
- Tab completes commands and parameters; names are case-insensitive.
- Comments: `#` for one line, `<# ... #>` for a block. A comment block at the top of a script with keywords such as `.SYNOPSIS`, `.DESCRIPTION`, `.EXAMPLE` becomes the script's `Get-Help` text.

### Help
`Get-Help cmdlet` shows help; out of the box only the syntax is installed. `Update-Help` (as administrator) downloads the full local help; `Get-Help cmdlet -Online` opens the web documentation.

## In one minute
- Windows scripting generations: batch, WSH (VBScript/JScript), PowerShell.
- Batch: `set` / `%var%`, `%1..%9`, `shift`, `:label` / `goto`, `if errorlevel n` means "at least n".
- Batch `for` uses `%%v` in files, `%v` at the prompt; `/f` reads a file.
- Logon/startup scripts now come from Group Policy instead of autoexec.bat.
- PowerShell = .NET based, object-oriented, cmdlets named Verb-Noun.
- Execution policy blocks scripts by default; RemoteSigned is the usual choice.
- Run scripts with `.\name.ps1` or `& "path with spaces"`; get help with `Get-Help` / `Update-Help`.
