This project involves writing, executing, deploying, and scheduling an automated Linux backup script (`backup.sh`) in a Cloud IDE environment.

---

### Key Objectives & Implementation Tasks

#### 1. Core Script Development (`backup.sh`)

Fix and complete a 13-task Bash script designed to identify and compress files modified within the past 24 hours:

* **Argument Handling & Variables:** Capture command-line positional parameters (`$1` for target directory, `$2` for destination directory).


* **Timestamp & Filename Generation:** Determine the current Unix timestamp (`date +%s`) and compute the cutoff time for 24 hours prior. Format the archive name as `backup-<timestamp>.tar.gz`.


* **Path Management:** Navigation using absolute paths (`pwd`) to safely switch between working and destination directories.


* **File Filtering:** Iterate through files using a wildcard loop (`for file in *`), checking each file's last modified timestamp (`date -r $file +%s`) against the 24-hour cutoff.


* **Archive & Cleanup:** Store matching files in a Bash array, bundle them into a compressed archive using `tar -czvf`, and move (`mv`) the final `.tar.gz` file to the specified destination path.



#### 2. System Deployment & Permissions

* **Executable Privileges:** Use `chmod +x backup.sh` to grant execution permissions to the script.


* **System Path Deployment:** Copy the script into the system binary path (`/usr/local/bin/`) via `sudo cp` so it can be executed globally.



#### 3. Automation via Cron

* **Scheduling:** Use `crontab -e` to configure a daily cron job scheduled to execute every 24 hours (`0 0 * * *`).


* **Execution Parameters:** Direct the scheduled task to execute `/usr/local/bin/backup.sh` with the required path arguments (`/home/project/important-documents /home/project`).



---

### Assessment Deliverables & Rubric Breakdown

The final submission is evaluated out of **20 points across 5 primary questions/tasks** (70% required to pass):

| Question | Deliverable Requirement | Grading Weight | Key Verifications Checked |
| --- | --- | --- | --- |
| **Question 1** | Completed `backup.sh` source code covering Tasks 1–13.

 | 13 pts *(1 pt per task)*<br> | Correct syntax, argument validation, path references, wildcard file iteration (`for file in *`), and `tar` execution.

 |
| **Question 2** | Saved output of `backup-permissions`.

 | 2 pts

 | Terminal prompt showing execution of `cat backup-permissions` and output verifying `-rwxr-xr-x` executable flags.

 |
| **Question 3** | Saved output of `backup-file-check`.

 | 2 pts

 | Output of `ls -l` verifying the timestamped `.tar.gz` archive in the destination directory.

 |
| **Question 4** | Saved output of `backup-script-copy`.

 | 1 pt

 | Terminal prompt showing `sudo cp` execution alongside `cat backup-script-copy` listing `/usr/local/bin/backup.sh`.

 |
| **Question 5** | Saved output of `crontab-schedule`.

 | 2 pts

 | Explicit `crontab -l` command execution showing `0 0 * * *` timing and exact argument paths (`/home/project/important-documents /home/project`).

 |
