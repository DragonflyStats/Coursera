### Directory Navigation Symbols

| Symbol | Stands for |
| --- | --- |
| `~` | Home directory |
| `/` | Root directory |
| `.` | Current directory |
| `..` | Parent directory |

### Date & Time Format Specifiers

| Specifier | Explanation |
| --- | --- |
| `%d` | Display the day of the month (`01` to `31`) |
| `%h` | Displays the abbreviated month name (`Jan` to `Dec`) |
| `%m` | Displays the month of the year (`01` to `12`) |
| `%Y` | Displays the four-digit year |
| `%T` | Displays the time in 24-hour format as `HH:MM:SS` |
| `%H` | Displays the hour |

### Common `ls` Options

| Option | Description |
| --- | --- |
| `-a` | List all files, including hidden files |
| `-d` | List directories only, do not include files |
| `-h` | With `-l` and `-s`, print sizes like `1K`, `234M`, `2G` |
| `-l` | Include attributes like permissions, owner, size, and last-modified date |
| `-S` | Sort by file size, largest first |
| `-t` | Sort by last-modified date, newest first |
| `-r` | Reverse the sort order |

### File Permissions

| Permission | Symbol |
| --- | --- |
| read | `r` |
| write | `w` |
| execute | `x` |

### `chmod` Options

| Option | Description |
| --- | --- |
| `r`, `w`, and `x` | Permissions: read, write, and execute, respectively |
| `u`, `g`, and `o` | User categories: owner, group, and all others, respectively |
| `+`, `-` | Operations: grant and revoke, respectively |

### Common `grep` Options

| Option | Description |
| --- | --- |
| `-n` | Along with the matching lines, also print the line numbers |
| `-c` | Get the count of matching lines |
| `-i` | Ignore the case of the text while matching |
| `-v` | Print all lines which do not contain the pattern |
| `-w` | Match only if the pattern matches whole words |

### `tar` Command Options

The `tar` command allows you to pack multiple files and directories into a single archive file.

| Option | Description |
| --- | --- |
| `-c` | Create new archive file |
| `-v` | Verbosely list files processed |
| `-f` | Archive file name |

### I/O Redirection

If you need to change the default input/output streams, the shell provides a feature called **I/O Redirection** using the following special characters:

| Symbol | Meaning |
| --- | --- |
| `<` | Input Redirection |
| `>` | Output Redirection |
| `>>` | Append Output |
| `2>` | Error Redirection |
