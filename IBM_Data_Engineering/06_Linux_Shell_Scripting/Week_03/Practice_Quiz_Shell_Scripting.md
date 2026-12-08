## Practice Quiz: Shell Scripting

---

### Question 1

What is one of the basic definitions of a script?

* **A)** Interactive command
* **B)** List of shell commands **(Correct Answer)**
* **C)** Compiled at runtime
* **D)** List of commands interpreted by a scripting language

> **Explainer:** A script is fundamentally a text file containing a sequence or list of shell commands that are interpreted and executed sequentially without requiring prior compilation.

---

### Question 2

Which of the following represents a 'shebang' directive?

* **A)** `#!compiler [optional-exe]`
* **B)** `#!compiler [directive]`
* **C)** `#!interpreter [directive]`
* **D)** `#!interpreter [optional-arg]` **(Correct Answer)**

> **Explainer:** The shebang (`#!`) directive appears on the very first line of a script, consisting of the magic number followed by the path to the interpreter and an optional argument (e.g., `#!/bin/bash`).

---

### Question 3

Filters take input from standard input and then return their output to standard output. What action describes the filter’s job?

* **A)** Interpreter
* **B)** Analyzer
* **C)** Provider
* **D)** Transformer **(Correct Answer)**

> **Explainer:** Filters (such as `grep`, `sort`, or `awk`) take standard input, perform processing or modification on the data, and output the result, fulfilling the role of a **transformer**.

---

### Question 4

The cron utility allows you to schedule jobs to run at specific times. What is `crond`?

* **A)** create, read, update, delete
* **B)** Service that interprets crontab files **(Correct Answer)**
* **C)** Cron table
* **D)** Crontab

> **Explainer:** `crond` (cron daemon) is the background service/daemon that continuously runs and checks crontab files every minute to submit scheduled jobs at their specified times.

---

### Question 5

Metacharacters are special characters with specific meanings for the shell. Which of the following metacharacters separates commands that are typed on the same line?

* **A)** Pound symbol
* **B)** Asterisk
* **C)** Question mark
* **D)** Semicolon **(Correct Answer)**

> **Explainer:** The semicolon (`;`) allows you to run multiple sequential commands on a single command line by separating them.
