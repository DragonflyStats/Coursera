## Graded Quiz: Shell Scripting

---

### Question 1

Which of the following is a cron job syntax?

* **A)** `crontab -e`
* **B)** `m h dom mon dow command` **(Correct Answer)**
* **C)** `command m h dom mon dow`
* **D)** `time day date command`

> **Explainer:** Cron job scheduling strictly follows the five-time parameter format (`minute hour day-of-month month day-of-week`) followed immediately by the command to execute.

---

### Question 2

Shell scripts are scripts that invoke a shell program. Which of the following invokes the Bourne shell program?

* **A)** `#!/bin/zsh`
* **B)** `#!/bin/sh` **(Correct Answer)**
* **C)** `#!/bin/ksh`
* **D)** `#!/bin/bash`

> **Explainer:** The shebang line `#!/bin/sh` specifically invokes the traditional Bourne shell interpreter.

---

### Question 3

Scheduling cron jobs involves a series of steps. Which command opens the crontab configuration file using the default text editor?

* **A)** `crontab`
* **B)** `cat crontab`
* **C)** `edit crontab`
* **D)** `crontab -e` **(Correct Answer)**

> **Explainer:** The `crontab -e` command opens the active user's crontab file for editing using the system's default text editor.

---

### Question 4

What results from chaining filters together?

* **A)** Pipeline **(Correct Answer)**
* **B)** Net
* **C)** Loader
* **D)** Multi-use script

> **Explainer:** Chaining multiple filters and commands together using pipes creates a continuous data processing sequence known as a pipeline.

---

### Question 5

I/O redirection is a set of features that redirect either the standard input or the standard output. Which symbol redirects an error message to a file?

* **A)** `>>`
* **B)** `<`
* **C)** `2>` **(Correct Answer)**
* **D)** `>`

> **Explainer:** File descriptor `2` corresponds to standard error (`stderr`), meaning `2>` redirects error outputs to a specified file.

---

### Question 6

What symbol is used to define a shell variable?

* **A)** dollar sign `$`
* **B)** greater than symbol `>`
* **C)** plus sign `+`
* **D)** equal sign `=` **(Correct Answer)**

> **Explainer:** Shell variables are declared and defined using the equal sign without spaces (e.g., `VAR=value`), while the dollar sign is used when referencing or evaluating them.

---

### Question 7

Quoting specifies whether the shell should interpret special characters as metacharacters, or ‘escape’ them. When used in conjunction with the echo command, which one of the following statements is true?

* **A)** The backslash “\” will not escape metacharacters when used within single quotes.
* **B)** Double quotes are used to interpret all contents as literal characters
* **C)** You can use the backslash “\” to interpret a single character as a metacharacter
* **D)** Single quotes are used to interpret all contents as literal characters. **(Correct Answer)**

> **Explainer:** Enclosing text in single quotes disables all special shell expansions and treats every character strictly as a literal string.

---

### Question 8

Which command lists all environment variables?

* **A)** `grep`
* **B)** `export`
* **C)** `-env`
* **D)** `env` **(Correct Answer)**

> **Explainer:** The `env` command prints all currently exported environment variables in the active shell session.

---

### Question 9

What is one benefit of shell scripts over compiled languages?

* **A)** Listed line by line in text files
* **B)** Interpreted at runtime
* **C)** Shorter runtimes
* **D)** Easier and faster to develop **(Correct Answer)**

> **Explainer:** Shell scripts enable rapid automation and prototyping because they are interpreted on the fly and quicker to write, test, and modify compared to compiled code.

---

### Question 10

Which symbol is used for chaining filter commands?

* **A)** equals sign `=`
* **B)** plus sign `+`
* **C)** colon `:`
* **D)** vertical bar `|` **(Correct Answer)**

> **Explainer:** The pipe symbol (`|`) redirects the standard output of one command directly into the standard input of the next command, facilitating filtering and chaining.## Graded Quiz: Shell Scripting

---

### Question 1

Which of the following is a cron job syntax?

* **A)** `crontab -e`
* **B)** `m h dom mon dow command` **(Correct Answer)**
* **C)** `command m h dom mon dow`
* **D)** `time day date command`

> **Explainer:** Cron job scheduling strictly follows the five-time parameter format (`minute hour day-of-month month day-of-week`) followed immediately by the command to execute.

---

### Question 2

Shell scripts are scripts that invoke a shell program. Which of the following invokes the Bourne shell program?

* **A)** `#!/bin/zsh`
* **B)** `#!/bin/sh` **(Correct Answer)**
* **C)** `#!/bin/ksh`
* **D)** `#!/bin/bash`

> **Explainer:** The shebang line `#!/bin/sh` specifically invokes the traditional Bourne shell interpreter.

---

### Question 3

Scheduling cron jobs involves a series of steps. Which command opens the crontab configuration file using the default text editor?

* **A)** `crontab`
* **B)** `cat crontab`
* **C)** `edit crontab`
* **D)** `crontab -e` **(Correct Answer)**

> **Explainer:** The `crontab -e` command opens the active user's crontab file for editing using the system's default text editor.

---

### Question 4

What results from chaining filters together?

* **A)** Pipeline **(Correct Answer)**
* **B)** Net
* **C)** Loader
* **D)** Multi-use script

> **Explainer:** Chaining multiple filters and commands together using pipes creates a continuous data processing sequence known as a pipeline.

---

### Question 5

I/O redirection is a set of features that redirect either the standard input or the standard output. Which symbol redirects an error message to a file?

* **A)** `>>`
* **B)** `<`
* **C)** `2>` **(Correct Answer)**
* **D)** `>`

> **Explainer:** File descriptor `2` corresponds to standard error (`stderr`), meaning `2>` redirects error outputs to a specified file.

---

### Question 6

What symbol is used to define a shell variable?

* **A)** dollar sign `$`
* **B)** greater than symbol `>`
* **C)** plus sign `+`
* **D)** equal sign `=` **(Correct Answer)**

> **Explainer:** Shell variables are declared and defined using the equal sign without spaces (e.g., `VAR=value`), while the dollar sign is used when referencing or evaluating them.

---

### Question 7

Quoting specifies whether the shell should interpret special characters as metacharacters, or ‘escape’ them. When used in conjunction with the echo command, which one of the following statements is true?

* **A)** The backslash “\” will not escape metacharacters when used within single quotes.
* **B)** Double quotes are used to interpret all contents as literal characters
* **C)** You can use the backslash “\” to interpret a single character as a metacharacter
* **D)** Single quotes are used to interpret all contents as literal characters. **(Correct Answer)**

> **Explainer:** Enclosing text in single quotes disables all special shell expansions and treats every character strictly as a literal string.

---

### Question 8

Which command lists all environment variables?

* **A)** `grep`
* **B)** `export`
* **C)** `-env`
* **D)** `env` **(Correct Answer)**

> **Explainer:** The `env` command prints all currently exported environment variables in the active shell session.

---

### Question 9

What is one benefit of shell scripts over compiled languages?

* **A)** Listed line by line in text files
* **B)** Interpreted at runtime
* **C)** Shorter runtimes
* **D)** Easier and faster to develop **(Correct Answer)**

> **Explainer:** Shell scripts enable rapid automation and prototyping because they are interpreted on the fly and quicker to write, test, and modify compared to compiled code.

---

### Question 10

Which symbol is used for chaining filter commands?

* **A)** equals sign `=`
* **B)** plus sign `+`
* **C)** colon `:`
* **D)** vertical bar `|` **(Correct Answer)**

> **Explainer:** The pipe symbol (`|`) redirects the standard output of one command directly into the standard input of the next command, facilitating filtering and chaining.
