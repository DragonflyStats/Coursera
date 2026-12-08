## Linux Shell and Networking Basics Assessment

---

### Question 1

Which shell is usually the default on Linux systems?

* **A)** zsh
* **B)** ksh
* **C)** Bourne again shell **(Correct Answer)**
* **D)** Bourne shell

> **Explainer:** Bash (Bourne Again Shell) is the standard default command-line interpreter on the vast majority of Linux distributions.

---

### Question 2

Which of the following statements would print the paths stored in your system’s PATH variable?

* **A)** man $PATH
* **B)** ps PATH
* **C)** echo $PATH **(Correct Answer)**
* **D)** echo PATH

> **Explainer:** The `echo` command prints strings or the value of a shell variable when preceded by a dollar sign (`$`).

---

### Question 3

Which one of the following is a Linux command for viewing file contents?

* **A)** page
* **B)** top
* **C)** cat **(Correct Answer)**
* **D)** append

> **Explainer:** The `cat` (concatenate) command is commonly used to display, combine, and view the contents of text files directly in the terminal.

---

### Question 4

Which command can you use to create a view of a text file which excludes consecutively repeated lines?

* **A)** uniq **(Correct Answer)**
* **B)** sort
* **C)** cut
* **D)** grep

> **Explainer:** The `uniq` command filters out duplicated lines, though it only removes repetitions if they appear consecutively in the file.

---

### Question 5

Fill in the blank. The `cd` command enables you to change directories with either an absolute path to the directory, which always starts from the base or “slash” directory, or as relative path, which starts from your ___________________.

* **A)** root directory
* **B)** user directory
* **C)** home directory
* **D)** present working directory **(Correct Answer)**

> **Explainer:** Relative paths specify a location starting from your current location, known technically as the Present Working Directory (PWD).

---

### Question 6

Which of the following common shell commands for managing directories is used to delete an empty directory?

* **A)** chmod
* **B)** rmdir **(Correct Answer)**
* **C)** mv
* **D)** mkdir

> **Explainer:** The `rmdir` (remove directory) command is specifically designed to safely delete empty directories from the filesystem.

---

### Question 7

Which of the following common shell commands for managing files or directories can be used to create an empty file or updates a file's timestamp?

* **A)** cp
* **B)** chmod
* **C)** mkdir
* **D)** touch **(Correct Answer)**

> **Explainer:** The `touch` command creates a new, empty file if it doesn't already exist, or updates the access and modification timestamps of an existing file.

---

### Question 8

Which statement regarding file archiving and compression is true?

* **A)** An archive file is a collection of data files and directories that are stored as a network packet.
* **B)** You would archive your file if you want it to fit on your hard drive.
* **C)** File compression involves reducing the size of a set of files by saving them as a single file.
* **D)** Archiving and compression are distinct processes that are usually combined. **(Correct Answer)**

> **Explainer:** Archiving groups multiple files and directories into a single archive file, while compression reduces their data size; in practice, these two operations are usually performed together (e.g., via `tar` and `gzip`).

---

### Question 9

Which common networking command displays information regarding your system’s communication devices?

* **A)** ping
* **B)** ifconfig **(Correct Answer)**
* **C)** wget
* **D)** curl

> **Explainer:** The `ifconfig` (interface configuration) command is used to view, initialize, and configure network interface parameters.

---

### Question 10

Which one of the following statement is false?

* **A)** The hostname command is used to get or set the host name and other information, such as the packet transmission rate, which uniquely identifies your computer. **(Correct Answer)**
* **B)** Entering "curl [www.google.com](https://www.google.com/search?q=https%3A%2F%2Fwww.google.com)" returns the entire HTML content of the landing page at [www.google.com](https://www.google.com/search?q=https%3A%2F%2Fwww.google.com), using the default HTTP protocol.
* **C)** The ping command sends packets known as ICMP (Internet Control Message Protocol) requests to the server, listens for a response, and prints a result.
* **D)** The curl command is a powerful tool that enables you to transfer data to and from URLs and supports many different protocols.

> **Explainer:** The `hostname` command only manages or displays the system hostname identifier—it does not handle network metrics like packet transmission rates.
