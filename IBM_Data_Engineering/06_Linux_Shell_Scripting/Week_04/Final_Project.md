### Final Project: Introduction & Hands-on Lab Summary

This document outlines the final hands-on project for the course, where you apply your Linux shell scripting and automation skills to solve a real-world enterprise bottleneck at **ABC International Inc.**

#### Scenario & Objective

Interns at ABC Inc. currently spend hours manually accessing encrypted password files on core servers to back up files updated within the last 24 hours. This manual process introduces human error and lowers security. As a lead Linux developer, your objective is to create an automated shell script named `backup.sh` that runs daily to back up these updated encrypted password files securely and efficiently.

---

### Hands-on Lab Task Overview & Grading Criteria

Depending on your submission track, your deliverables are evaluated through either **AI-Graded Submission** or **Peer-Graded Submission**:

#### Option 1: AI-Graded Submission and Evaluation

* **Task 1:** Submit code snippets from the `backup.sh` script displaying correct code across the 13 implementation tasks (13 points: 1 point per task).
* **Task 2:** Copy and paste the terminal output saved in `backup-permissions`, showing executable permissions for `backup.sh` (2 points).
* **Task 3:** Copy and paste the terminal output saved in `backup-file-check`, verifying the backup file in the current directory with the correct naming convention (2 points).
* **Task 4:** Copy and paste the terminal output saved in `backup-script-copy`, confirming the script has been successfully copied to `/usr/local/bin/` (1 point).
* **Task 5:** Copy and paste the terminal output saved in `crontab-schedule`, confirming the cron job schedule runs every 24 hours (2 points).

#### Option 2: Peer-Graded Submission and Evaluation

* **Tasks 1–13:** Upload screenshots of sections from the `backup.sh` script displaying correct code (13 points: 1 point per task).
* **Task 14:** Submit your completed `backup.sh` file (1 point).
* **Task 15:** Upload screenshot showing executable permissions named `15-executable.jpeg` or `.png` (2 points).
* **Task 16:** Upload screenshot showing the compressed backup archive file named `backup-[TIMESTAMP].tar.gz` (2 points).
* **Task 17:** Upload screenshot showing the crontab schedule of once every day named `17-crontab.jpeg` or `.png` (2 points).
