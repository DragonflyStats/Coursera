Here is a progressive list of short exercises and drills designed to help you build confidence in Bash shell scripting, starting with 10 beginner-friendly exercises followed by intermediate and advanced challenges.

---

### Level 1: 10 Easy Starter Drills

#### 1. Hello World with Shebang

* **Goal:** Create and run your first shell script.
* **Task:** Create a script named `hello.sh`. Make it print "Hello, Shell Scripting!" to the terminal.
* **Key Concept:** Shebang (`#!/bin/bash`) and `echo`.



#### 2. Print User & Current Directory

* **Goal:** Combine system informational commands inside a script.
* **Task:** Write a script that outputs your current logged-in user name and current working directory path.


* **Key Commands:** `whoami`, `pwd`.



#### 3. Working with Variables

* **Goal:** Assign and display variable values properly.
* **Task:** Create a script that defines two variables, `NAME` and `COURSE`, and prints `"Welcome [NAME] to [COURSE]"`.
* **Key Concept:** No spaces around `=` when defining variables (`NAME="Alex"`) and referencing them with `$` (`$NAME`).



#### 4. Interactive Input with `read`

* **Goal:** Accept user input during execution.
* **Task:** Prompt the user to enter their favorite command line tool and print a response using their input.
* **Key Command:** `read variable_name`.

#### 5. Command Positional Arguments

* **Goal:** Pass parameters directly when running a script.
* **Task:** Write a script that takes two arguments from the terminal (`./script.sh Arg1 Arg2`) and prints them.


* **Key Concept:** Positional parameters `$1` and `$2`.



#### 6. Simple File Existence Check

* **Goal:** Use conditional statements (`if/else`) to check files.
* **Task:** Take a filename as an argument ($1) and print whether the file exists or not.


* **Key Concept:** `if [[ -f $1 ]]`.



#### 7. Directory Verification

* **Goal:** Validate directory paths before taking action.
* **Task:** Write a script that checks if a path passed as an argument is a valid directory.


* **Key Concept:** `if [[ -d $1 ]]`.



#### 8. Word & Line Counter

* **Goal:** Pass a text file into a filter command within a script.
* **Task:** Write a script that accepts a text file name and prints the line and word count.


* **Key Command:** `wc -l` and `wc -w`.



#### 9. Basic For Loop

* **Goal:** Loop through a range of numbers or list of items.
* **Task:** Create a script that prints numbers 1 through 5 using a `for` loop.


* **Key Syntax:** `for i in {1..5}; do ... done`.



#### 10. File Creation Loop

* **Goal:** Automate repetitive file tasks.
* **Task:** Write a script that creates three empty files named `test1.txt`, `test2.txt`, and `test3.txt` inside a directory.


* **Key Commands:** `for`, `touch`.



---

### Level 2: Intermediate Exercises

#### 11. Command Substitution & Timestamps

* **Goal:** Capture the output of a Linux command into a variable.
* **Task:** Create a script that generates a log file named `log-<timestamp>.txt` using the current Unix timestamp.


* **Key Concept:** `current_time=$(date +%s)`.



#### 12. Backup Directory Archiver

* **Goal:** Compress directory contents into a archive.


* **Task:** Write a script that accepts a directory path, creates a `.tar.gz` archive of its files, and moves it to a destination folder.


* **Key Commands:** `tar -czvf`, `mv`.



#### 13. File Extension Mass Renamer

* **Goal:** Loop through files matching a pattern and alter them.


* **Task:** Write a script that iterates over all `.txt` files in a folder using `for file in *` and renames them to `.bak` extension.


* **Key Concept:** `for file in *.txt`.



#### 14. Argument Count Validator

* **Goal:** Ensure user provides exact required arguments before executing script logic.
* **Task:** Write a script requiring exactly 2 parameters. If the parameter count isn't equal to 2, print usage instructions and exit.


* **Key Concept:** `$#` argument counter check (`if [[ $# != 2 ]]`).



#### 15. Search Log Files with Pipelines

* **Goal:** Combine filters using pipes (`|`) inside a script.


* **Task:** Search a log file for lines containing `"ERROR"` and output the matching lines along with a count of total errors found.


* **Key Commands:** `grep "ERROR" file.log | wc -l`.



---

### Level 3: Practical Automation Challenges

#### 16. Disk Space Alert

* **Goal:** Monitor system resources and print conditional warnings.


* **Task:** Check disk usage using `df` and display a warning message if available space is below a specific threshold.


* **Key Commands:** `df -h`, string/numeric comparisons.



#### 17. Environment Variable Reporter

* **Goal:** Distinguish between local and environment variables.


* **Task:** Write a script that sets a local variable, exports an environment variable using `export`, and prints active variables.


* **Key Commands:** `export`, `env`, `set`.



#### 18. Age-Based File Filter

* **Goal:** Inspect file modification times.


* **Task:** Write a loop that checks files in a target directory and filters out those modified within the last 24 hours using Unix timestamps.


* **Key Commands:** `date -r $file +%s` arithmetic comparisons.



#### 19. System Diagnostic Health Check

* **Goal:** Combine diagnostic commands into a single summary report.


* **Task:** Create a system health script that outputs current date, uptime, active network interface info, running user, and disk usage to a output file.


* **Key Commands:** `hostname`, `whoami`, `ifconfig`, `df -h`, output redirection (`>`).



#### 20. Automated Cron Task

* **Goal:** Schedule a shell script to run automatically in the background.


* **Task:** Take any script built in previous drills, grant execution permissions (`chmod +x`), copy it to system path `/usr/local/bin/`, and schedule it to run daily via `crontab -e`.


* **Key Syntax:** `0 0 * * * /usr/local/bin/your_script.sh`.
