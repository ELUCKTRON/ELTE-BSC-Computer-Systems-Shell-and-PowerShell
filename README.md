# 🐚 Computer Systems (Shell and PowerShell) — Course Materials

<p align="center">
  <img alt="University: ELTE" src="https://img.shields.io/badge/University-ELTE-1F4E79?style=for-the-badge">
  <img alt="Program: BSc Computer Science" src="https://img.shields.io/badge/Program-BSc%20Computer%20Science-1F4E79?style=for-the-badge">
  <img alt="Semester: 1" src="https://img.shields.io/badge/Semester-1-6A1B9A?style=for-the-badge">
  <img alt="Summaries: 22" src="https://img.shields.io/badge/Summaries-22-B26A00?style=for-the-badge">
  <img alt="Status: Completed" src="https://img.shields.io/badge/Status-Completed-2E7D32?style=for-the-badge">
</p>

<p align="center">
  <img alt="Bash" src="https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&amp;logo=gnubash&amp;logoColor=white">
  <img alt="PowerShell" src="https://img.shields.io/badge/PowerShell-5391FE?style=for-the-badge">
  <img alt="Linux" src="https://img.shields.io/badge/Linux-333333?style=for-the-badge&amp;logo=linux&amp;logoColor=white">
  <img alt="sed and awk" src="https://img.shields.io/badge/sed%20and%20awk-555555?style=for-the-badge">
</p>

> **Lecture summaries, practice summaries, homework and exam practice for the course Computer Systems (Shell and PowerShell), sorted class by class.** Made for students who take this course now, prepare for the exam, or want to learn the topic on their own.

---

## 📖 Table of Contents

- [📚 About the Course](#-about-the-course)
- [🧠 Topics Covered](#-topics-covered)
- [📅 Class by Class](#-class-by-class)
- [📂 Repository Structure](#-repository-structure)
- [🚀 Getting Started](#-getting-started)
- [🔗 External Resources](#-external-resources)
- [📜 Disclaimer](#-disclaimer)
- [🌟 Star This Repo](#-star-this-repo)

---

## 📚 About the Course

| Detail | Info |
|---|---|
| **🏫 University** | Eötvös Loránd University (ELTE), Budapest |
| **🎓 Program** | BSc Computer Science |
| **📆 Semester** | 1 |
| **📘 Lectures** | 11 summaries (PDF and Markdown) |
| **📝 Practices** | 10 summaries (PDF and Markdown) |
| **📎 Extra** | [Shell and PowerShell Helper](<practices/shell-and-powershell-helper.pdf>) |
| **🏠 Homework** | 8 files in [`homework/`](homework) |
| **🧾 Exams** | 32 files in [`exams/`](exams) |
| **🧰 Tools** | Bash, PowerShell, Linux, sed and awk |

Semester 1 course on how a computer and its operating system work, and how to control them from the command line. It covers the file system and permissions, processes, redirection and filters, regular expressions, Bash shell scripting with sed and awk, networks, Windows scripting and PowerShell, and ends with encryption and RSA.

🎯 In this course we learned to control a computer from the command line and to automate work with Bash and PowerShell scripts.

---

## 🧠 Topics Covered

- **Computers and data** — architecture, bits and bytes, tasks of an operating system
- **Files and permissions** — the Linux file system and who may do what
- **Processes and filters** — redirection, pipes and regular expressions
- **Shell scripting** — variables, parameters, tests, loops and functions
- **sed and awk** — search, replace and calculate in text files
- **Networks** — layer models, IP addresses, DNS and DHCP
- **Windows scripting** — batch files and Windows Script Host
- **PowerShell** — objects instead of text, pipelines, functions and administration
- **Encryption** — the RSA algorithm and the number theory behind it

---

## 📅 Class by Class

The number of a class is also the number at the start of the file names, so every file with `01-` belongs to class 1.

| Class | Lecture | Practice |
|:---:|---|---|
| **01** | [Introduction: Computers, Data and Architecture](<lectures/01-introduction.pdf>) | [Introduction: Inside the Computer](<practices/01-inside-the-computer.pdf>) |
| **02** | [Operating System Tasks, File System and Permissions](<lectures/02-operating-system-tasks.pdf>) | [Linux Basics: Remote Access, Files and Archives](<practices/02-linux-basics.pdf>) |
| **03** | [Processes, Redirection, Filters and Regular Expressions](<lectures/03-processes-filters-and-regex.pdf>) | [Editors, Permissions and Processes](<practices/03-editors-permissions-and-processes.pdf>) |
| **04** | [Shell Variables, Parameters and Logical Tests](<lectures/04-shell-variables-and-tests.pdf>) | – |
| **05** | [Control Structures and Functions in Shell Scripts](<lectures/05-control-structures.pdf>) | [First Shell Scripts: Variables, Parameters and Filters](<practices/05-first-shell-scripts.pdf>) |
| **06** | [Text Processing with sed and awk](<lectures/06-sed-and-awk.pdf>) | [Control Structures: test, if, case and Loops](<practices/06-control-structures.pdf>) |
| **07** | [System Basics and Networks](<lectures/07-networks.pdf>) | [Script Practice: Loops over Arguments and Files, grep and sed](<practices/07-script-practice-grep-and-sed.pdf>) |
| **08** | [Scripting on Windows: Batch, WSH and a First Look at PowerShell](<lectures/08-windows-scripting.pdf>) | [Regular Expressions with grep, sed and awk](<practices/08-regex-with-grep-sed-and-awk.pdf>) |
| **09** | [PowerShell Basics: Objects, Variables, Arrays and Control Flow](<lectures/09-powershell.pdf>) | – |
| **10** | [PowerShell: Functions, Pipelines and Administration](<lectures/10-powershell-2.pdf>) | [PowerShell Basics: Commands, Pipeline, Variables](<practices/10-powershell-basics.pdf>) |
| **11** | – | [PowerShell: Control Structures, Parameters, Functions and Files](<practices/11-powershell-control-structures.pdf>) |
| **12** | – | [PowerShell Practice: Random Data, Files, Processes, Errors and Regex](<practices/12-powershell-practice-scripts.pdf>) |
| **13** | [Encryption and the RSA Algorithm](<lectures/13-rsa.pdf>) | – |

---

## 📂 Repository Structure

Click a name to open it. ✅ is in this repository, 🔒 is not included.

<pre>
<b>Computer Systems (Shell and PowerShell)/</b>
│
├── ✅ <a href="README.md">README.md</a>
│
├── <b>lectures/</b>  <i>11 summaries (PDF + md)</i>
│   ├── ✅ <a href="lectures/01-introduction.pdf">01-introduction</a>  (<a href="lectures/01-introduction.md">md</a>)
│   ├── ✅ <a href="lectures/02-operating-system-tasks.pdf">02-operating-system-tasks</a>  (<a href="lectures/02-operating-system-tasks.md">md</a>)
│   ├── ✅ <a href="lectures/03-processes-filters-and-regex.pdf">03-processes-filters-and-regex</a>  (<a href="lectures/03-processes-filters-and-regex.md">md</a>)
│   ├── ✅ <a href="lectures/04-shell-variables-and-tests.pdf">04-shell-variables-and-tests</a>  (<a href="lectures/04-shell-variables-and-tests.md">md</a>)
│   ├── ✅ <a href="lectures/05-control-structures.pdf">05-control-structures</a>  (<a href="lectures/05-control-structures.md">md</a>)
│   ├── ✅ <a href="lectures/06-sed-and-awk.pdf">06-sed-and-awk</a>  (<a href="lectures/06-sed-and-awk.md">md</a>)
│   ├── ✅ <a href="lectures/07-networks.pdf">07-networks</a>  (<a href="lectures/07-networks.md">md</a>)
│   ├── ✅ <a href="lectures/08-windows-scripting.pdf">08-windows-scripting</a>  (<a href="lectures/08-windows-scripting.md">md</a>)
│   ├── ✅ <a href="lectures/09-powershell.pdf">09-powershell</a>  (<a href="lectures/09-powershell.md">md</a>)
│   ├── ✅ <a href="lectures/10-powershell-2.pdf">10-powershell-2</a>  (<a href="lectures/10-powershell-2.md">md</a>)
│   └── ✅ <a href="lectures/13-rsa.pdf">13-rsa</a>  (<a href="lectures/13-rsa.md">md</a>)
│
├── <b>practices/</b>  <i>11 summaries (PDF + md) + code</i>
│   ├── ✅ <a href="practices/01-inside-the-computer.pdf">01-inside-the-computer</a>  (<a href="practices/01-inside-the-computer.md">md</a>)
│   ├── ✅ <a href="practices/02-linux-basics.pdf">02-linux-basics</a>  (<a href="practices/02-linux-basics.md">md</a>)
│   ├── ✅ <a href="practices/03-editors-permissions-and-processes.pdf">03-editors-permissions-and-processes</a>  (<a href="practices/03-editors-permissions-and-processes.md">md</a>)
│   ├── ✅ <a href="practices/05-first-shell-scripts.pdf">05-first-shell-scripts</a>  (<a href="practices/05-first-shell-scripts.md">md</a>)
│   ├── ✅ <a href="practices/05-first-shell-scripts-hello.sh">05-first-shell-scripts-hello.sh</a>
│   ├── ✅ <a href="practices/05-first-shell-scripts-users-from-university-network.sh">05-first-shell-scripts-users-from-university-network.sh</a>
│   ├── ✅ <a href="practices/06-control-structures.pdf">06-control-structures</a>  (<a href="practices/06-control-structures.md">md</a>)
│   ├── ✅ <a href="practices/06-control-structures-divisible-by-3.sh">06-control-structures-divisible-by-3.sh</a>
│   ├── ✅ <a href="practices/06-control-structures-number-in-interval.sh">06-control-structures-number-in-interval.sh</a>
│   ├── ✅ <a href="practices/07-script-practice-grep-and-sed.pdf">07-script-practice-grep-and-sed</a>  (<a href="practices/07-script-practice-grep-and-sed.md">md</a>)
│   ├── ✅ <a href="practices/07-script-practice-grep-and-sed-factorial.sh">07-script-practice-grep-and-sed-factorial.sh</a>
│   ├── ✅ <a href="practices/07-script-practice-grep-and-sed-find-user-names.sh">07-script-practice-grep-and-sed-find-user-names.sh</a>
│   ├── ✅ <a href="practices/07-script-practice-grep-and-sed-sort-words-until-end.sh">07-script-practice-grep-and-sed-sort-words-until-end.sh</a>
│   ├── ✅ <a href="practices/08-regex-with-grep-sed-and-awk.pdf">08-regex-with-grep-sed-and-awk</a>  (<a href="practices/08-regex-with-grep-sed-and-awk.md">md</a>)
│   ├── ✅ <a href="practices/10-powershell-basics.pdf">10-powershell-basics</a>  (<a href="practices/10-powershell-basics.md">md</a>)
│   ├── ✅ <a href="practices/11-powershell-control-structures.pdf">11-powershell-control-structures</a>  (<a href="practices/11-powershell-control-structures.md">md</a>)
│   ├── ✅ <a href="practices/12-powershell-practice-scripts.pdf">12-powershell-practice-scripts</a>  (<a href="practices/12-powershell-practice-scripts.md">md</a>)
│   └── ✅ <a href="practices/shell-and-powershell-helper.pdf">shell-and-powershell-helper</a>  (<a href="practices/shell-and-powershell-helper.md">md</a>)
│
├── <b>homework/</b>  <i>homework and projects</i>
│   ├── ✅ <a href="homework/01-inside-the-computer-cpu-bottom.jpg">01-inside-the-computer-cpu-bottom.jpg</a>
│   ├── ✅ <a href="homework/01-inside-the-computer-cpu-cooler.jpg">01-inside-the-computer-cpu-cooler.jpg</a>
│   ├── ✅ <a href="homework/01-inside-the-computer-motherboard.jpg">01-inside-the-computer-motherboard.jpg</a>
│   ├── ✅ <a href="homework/01-inside-the-computer-open-pc-case.jpg">01-inside-the-computer-open-pc-case.jpg</a>
│   ├── ✅ <a href="homework/01-inside-the-computer-ram-module.jpg">01-inside-the-computer-ram-module.jpg</a>
│   └── ✅ <a href="homework/course-query">course-query/</a>
│       ├── ✅ <a href="homework/course-query/course-query.sh">course-query.sh</a>
│       ├── ✅ <a href="homework/course-query/students.dat">students.dat</a>
│       └── ✅ <a href="homework/course-query/teams.dat">teams.dat</a>
│
├── <b>exams/</b>  <i>exam papers and solutions</i>
│   ├── ✅ <a href="exams/shell-exam-my-solutions">shell-exam-my-solutions/</a>  <i>6 files</i>
│   ├── ✅ <a href="exams/shell-extra-tasks">shell-extra-tasks/</a>  <i>6 files</i>
│   ├── ✅ <a href="exams/shell-sample-exam-solutions">shell-sample-exam-solutions/</a>  <i>20 files</i>
│   └── 🔒 <i>2 files not included</i>
│
└── 🔒 university/  <i>slides and sheets from the university, not included</i>
</pre>

---

## 🚀 Getting Started

```bash
# shell scripts (Linux, macOS, WSL or Git Bash), for example the greatest common divisor of 12 and 18
sh exams/shell-sample-exam-solutions/b3-greatest-common-divisor.sh 12 18

# PowerShell: save an example from the summaries as script.ps1, then start it
powershell -ExecutionPolicy Bypass -File script.ps1
```

---

## 🔗 External Resources

| Resource | What it is good for |
|---|---|
| [GNU Bash Manual](https://www.gnu.org/software/bash/manual/) | The complete reference for Bash |
| [ShellCheck](https://www.shellcheck.net/) | Finds mistakes in shell scripts |
| [PowerShell Documentation](https://learn.microsoft.com/en-us/powershell/) | Official guide and command reference |
| [regex101](https://regex101.com/) | Test regular expressions and see why they match |

---

## 📜 Disclaimer

This repository is for learning only. It is a student project, not an official page of ELTE, and not connected to it.

- Slides, exercise sheets, official solutions and exam papers belong to the university and their authors.
- There can be mistakes. Check important things with the official course material.
- Use this material to learn, not to submit it as homework.

---

## 🌟 Star This Repo

If these materials help you, please give this repository a ⭐. It costs one click and helps other students to find it.

Found a mistake? Open an issue, every correction is welcome.

---

<p align="center">
  Made with 🐚 by <a href="https://github.com/ELUCKTRON">ELUCKTRON</a> for computer science students
</p>
