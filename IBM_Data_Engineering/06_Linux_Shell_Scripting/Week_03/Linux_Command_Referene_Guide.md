# Linux Command Reference Guide

---

## 1. Basic Directory Symbols

| Symbol | Meaning |
| --- | --- |
| `~` | Home directory |
| `/` | Root directory |
| `.` | Current directory |
| `..` | Parent directory |

---

## 2. File Listing (`ls`) Options

| Option | Description |
| --- | --- |
| `-a` | List all files, including hidden files |
| `-d` | List directories only, excluding files |
| `-h` | Print human-readable file sizes (e.g., 1K, 234M, 2G) when used with `-l` or `-s` |
| `-l` | Include detailed attributes (permissions, owner, size, last-modified date) |
| `-S` | Sort by file size, largest first |
| `-t` | Sort by last-modified date, newest first |
| `-r` | Reverse the sort order |

---

## 3. File Permissions

### Permission Types

| Permission | Symbol |
| --- | --- |
| Read | `r` |
| Write | `w` |
| Execute | `x` |

### Permission Modification Options

| Option / Symbol | Description |
| --- | --- |
| `r`, `w`, `x` | Permissions: read, write, and execute |
| `u`, `g`, `o` | User categories: owner (`u`), group (`g`), and all others (`o`) |
| `+`, `-` | Operations: grant (`+`) and revoke (`-`) |

---

## 4. Date and Time Specifiers

| Specifier | Explanation |
| --- | --- |
| `%d` | Day of the month (01 to 31) |
| `%h` | Abbreviated month name (Jan to Dec) |
| `%m` | Month of the year (01 to 12) |
| `%Y` | Four-digit year |
| `%T` | Time in 24-hour format as HH:MM:SS |
| `%H` | Hour |

---

## 5. Text Search (`grep`) Options

| Option | Description |
| --- | --- |
| `-n` | Print line numbers alongside matching lines |
| `-c` | Get the total count of matching lines |
| `-i` | Ignore case sensitivity while matching text |
| `-v` | Print all lines that *do not* contain the pattern |
| `-w` | Match only if the pattern matches whole words |

---

## 6. Archive Management (`tar`) Options

The `tar` command packs multiple files and directories into a single archive file.

| Option | Description |
| --- | --- |
| `-c` | Create a new archive file |
| `-v` | Verbosely list files processed |
| `-f` | Specify the archive file name |

---

## 7. Input/Output (I/O) Redirection

When default inputs and outputs need to be changed, the shell provides I/O redirection features using the following special characters:

| Symbol | Meaning |
| --- | --- |
| `<` | Input redirection |
| `>` | Output redirection |
| `>>` | Append output |
| `2>` | Error redirection |
