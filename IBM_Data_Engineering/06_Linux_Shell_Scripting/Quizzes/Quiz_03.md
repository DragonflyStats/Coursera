## Linux Shell Scripting and Administration Assessment

---

### Question 1

Shell scripts are scripts that invoke a shell program. Which of the following invokes the Bourne shell program?

* **A)** `#!/bin/sh` **(Correct Answer)**
* **B)** `#!/bin/bash`
* **C)** `#!/bin/ksh`
* **D)** `#!/bin/zsh`

> **Explainer:** The shebang line `#!/bin/sh` invokes the traditional Bourne shell (or standard system shell interpreter), whereas `#!/bin/bash` specifically invokes the Bourne Again Shell.

---

### Question 2

What is one benefit of shell scripts over compiled languages?

* **A)** Interpreted at runtime
* **B)** Shorter runtimes
* **C)** Easier and faster to develop **(Correct Answer)**
* **D)** Listed line by line in text files

> **Explainer:** Shell scripts allow for rapid automation and prototyping because they are interpreted and quicker to write, test, and modify compared to compiling source code.

---

### Question 3

Which symbol is used for chaining filter commands?

* **A)** vertical bar `|` **(Correct Answer)**
* **B)** equals sign `=`
* **C)** plus sign `+`
* **D)** colon `:`

> **Explainer:** The pipe symbol (`|`) redirects the standard output of one command directly as standard input to the next, enabling command chaining.

---

### Question 4

What results from chaining filters together?

* **A)** Loader
* **B)** Pipeline **(Correct Answer)**
* **C)** Net
* **D)** Multi-use script

> **Explainer:** Chaining multiple filters and commands together creates a data processing sequence known as a pipeline.

---

### Question 5

What symbol do you use to a define shell variable?

* **A)** dollar sign `$`
* **B)** greater than symbol `>`
* **C)** equal sign `=` **(Correct Answer)**
* **D)** plus sign `+`

> **Explainer:** Shell variables are defined using the equal sign without spaces (e.g., `VAR=value`), while the dollar sign is used when referencing or evaluating their values.

---

### Question 6

Which command lists all environment variables?

* **A)** `-env`
* **B)** `env` **(Correct Answer)**
* **C)** `grep`
* **D)** `export`

> **Explainer:** The `env` command prints all currently exported environment variables in the active shell session.

---

### Question 7

Which of the following is a cron job syntax?

* **A)** `command m h dom mon dow`
* **B)** `crontab -e`
* **C)** `time day date command`
* **D)** `m h dom mon dow command` **(Correct Answer)**

> **Explainer:** Cron scheduling follows the five-time parameter format (`minute hour day-of-month month day-of-week`) followed immediately by the command to execute.

---

### Question 8

Scheduling cron jobs involves a series of steps. Which command opens the crontab configuration file using the default text editor?

* **A)** `crontab -e` **(Correct Answer)**
* **B)** `crontab`
* **C)** `edit crontab`
* **D)** `cat crontab`

> **Explainer:** The `crontab -e` command opens the current user's crontab file for editing using the system's default text editor.

---

### Question 9

Quoting specifies whether the shell should interpret special characters as metacharacters, or ‘escape’ them. When used in conjunction with the echo command, which one of the following statements is true?

* **A)** Single quotes are used to interpret all contents as literal characters. **(Correct Answer)**
* **B)** You can use the backslash “\” to interpret a single character as a metacharacter
* **C)** Double quotes are used to interpret all contents as literal characters
* **D)** The backslash “\” will not escape metacharacters when used within single quotes.

> **Explainer:** Single quotes suppress all shell expansions and treat every character enclosed within them as a literal string.

---

### Question 10

I/O redirection is a set of features that redirect either the standard input or the standard output. Which symbol redirects an error message to a file?

* **A)** `<`
* **B)** `>`
* **C)** `2>` **(Correct Answer)**
* **D)** `>>`

> **Explainer:** File descriptor `2` represents standard error (`stderr`), so `2>` redirects error messages to a specified file.
