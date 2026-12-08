## Navigation Commands

### 1. The `ls` Command (List Directory Contents)

The `ls` command lists all files and directories contained within a specified directory tree.

* **Basic Usage:** Lists contents of your current working directory.
```bash
ls

```


* **Common Options:**
* `ls -l`: Displays a detailed (long) listing including permissions, owner, size, and timestamp.
* `ls -a`: Shows all files, including hidden files (those starting with a dot, like `.gitignore`).
* `ls -lh`: Combines the long listing with human-readable file sizes (e.g., 4K, 25M, 2G).



---

### 2. The `cd` Command (Change Directory)

The `cd` command allows you to navigate between different directories in the Linux filesystem.

* **Basic Usage:** Moves you into a specified folder.
```bash
cd Documents

```


* **Going Back Up:**
```bash
cd ..

```


*(Moves you up one level to the parent directory)*
* **Returning to Home:**
```bash
cd ~

```


*(Takes you straight to your user home directory)*

---

### 3. Understanding Paths and Shortcuts

Navigation relies heavily on understanding how paths and shortcuts map out the filesystem.

* **Absolute Paths:** Specify the exact location starting from the root directory (`/`).
* *Example:* `cd /home/user/Downloads`


* **Relative Paths:** Specify a location relative to your current working directory.
* *Example:* If you are currently in `/home/user` and want to enter the `Documents` folder inside it, you simply type: `cd Documents`


* **Useful Shortcuts:**
* `.` represents the **current** directory (e.g., `./script.sh` runs a script in the current folder).
* `..` represents the **parent** directory.
* `~` represents the **home** directory of the current user.
