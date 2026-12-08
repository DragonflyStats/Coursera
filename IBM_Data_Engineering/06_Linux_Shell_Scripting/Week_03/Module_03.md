# Shell Variables and Pipes: A Comprehensive Guide

---

## Part 1: A Brief Introduction to Shell Variables

### Learning Objectives

After completing this reading, you will be able to:

* Describe shell variables.
* Create shell variables.

---

### What is a Shell Variable?

Shell variables offer a powerful way to store, access, and modify information (such as numbers, character strings, and other data structures) by name.

Consider the following example:

```bash
$ firstname=Jeff
$ echo $firstname
Jeff

```

* **Line 1 (`firstname=Jeff`)**: Assigns the value `Jeff` to a new variable called `firstname`.
* **Line 2 (`echo $firstname`)**: Accesses and displays the value of the variable using the `echo` command along with the special character `$` in front of the variable name to extract its value.

This is the most basic way to create a shell variable and assign it a value all in one step.

---

### Reading User Input into a Shell Variable

Another way to create a shell variable is by using the `read` command. When executed on the command line, the shell waits for text input:

```bash
$ read lastname
Grossman
$ echo $lastname
Grossman

```

You can also echo the values of multiple variables at once:

```bash
$ echo $firstname $lastname
Jeff Grossman

```

The `read` command is particularly useful in shell scripting. It allows scripts to prompt users for input, storing responses in shell variables for active use. Additionally, command-line arguments can be passed to scripts and automatically assigned to shell variables.

---

### Summary

* Shell variables store values and allow users to access them later by name.
* You can create shell variables by directly declaring a variable and value, or by using the `read` command.

---

---

## Part 2: Pipes

### Learning Objectives

After completing this reading, you will be able to:

* Describe pipes.
* Use pipes to combine commands when working with strings and text file contents.
* Use pipes to extract information from data.

---

### What are Pipes?

Put simply, pipes are commands in Linux that allow you to use the output of one command as the input of another.

Pipes use the following format:

```bash
[command 1] | [command 2] | [command 3] ... | [command n]

```

There is no limit to the number of times you can chain pipes in a row!

---

### Pipe Examples

#### 1. Combining Commands

Recall the functions of `sort` and `uniq`:

* `sort`: Sorts the lines of text in a file and displays the result.
* `uniq`: Prints a text file with any consecutive, repeated lines collapsed to a single line.

Suppose you have a file named `pets.txt` with the following contents:

```text
goldfish
dog
cat
parrot
dog
goldfish
goldfish

```

Using `sort` alone:

```bash
$ sort pets.txt
cat
dog
dog
goldfish
goldfish
goldfish
parrot

```

*(The file is sorted, but duplicated lines of "dog" and "goldfish" remain.)*

Using `uniq` alone:

```bash
$ uniq pets.txt
goldfish
dog
cat
parrot
dog
goldfish

```

*(Consecutive duplicates are removed, but non-consecutive duplicates of "dog" and "goldfish" remain.)*

By combining the two commands using a pipe (`sort` then `uniq`), you get:

```bash
$ sort pets.txt | uniq
cat
dog
goldfish
parrot

```

Since `sort` groups identical items consecutively and `uniq` removes all consecutive duplicates, combining the commands prints only the unique lines from `pets.txt`.

---

#### 2. Applying Commands to Strings and Files

Some commands—such as `tr` (translate), which replaces characters in input text—only accept standard input (text entered from your keyboard) rather than strings or filenames directly. Piping solves this limitation.

* **With strings (`echo` + `tr`)**: Replace all vowels in a string with underscores (`_`):
```bash
$ echo "Linux and shell scripting are awesome\!" | tr "aeiou" "_"
L_n_x _nd sh_ll scr_pt_ng _r_ _w_s_m_!

```


* **Using the complement option (`-c`)**: Replace all consonants with an underscore:
```bash
$ echo "Linux and shell scripting are awesome\!" | tr -c "aeiou" "_"
_i_u__a_____e______i__i___a_e_a_e_o_e_

```


* **With files (`cat` + `tr`)**: Change all text in a file to uppercase:
```bash
$ cat pets.txt | tr "[a-z]" "[A-Z]"
GOLDFISH
DOG
CAT
PARROT
DOG
GOLDFISH
GOLDFISH

```



You can continue building pipelines to combine operations, such as returning only unique uppercase lines:

```bash
$ sort pets.txt | uniq | tr "[a-z]" "[A-Z]"
CAT
DOG
GOLDFISH
PARROT

```

---

#### 3. Extracting Information from JSON Files

Consider a JSON file representing cryptocurrency data saved locally as `Bitcoinprice.txt`:

```json
{
  "coin": {
    "id": "bitcoin",
    "icon": "https://static.coinstats.app/coins/Bitcoin6l39t.png",
    "name": "Bitcoin",
    "symbol": "BTC",
    "rank": 1,
    "price": 57907.78008618953,
    "priceBtc": 1,
    "volume": 48430621052.9856
  }
}

```

To extract the price field using `grep`, use the following extended regular expression:

```bash
grep -oE "\"price\"\s*:\s*[0-9]*\.?[0-9]*"

```

**Breakdown of the grep statement:**

* `-o`: Tells `grep` to return only the matching portion.
* `-E`: Enables extended regular expression symbols (such as `?`).
* `\"price\"`: Matches the string `"price"`.
* `\s*`: Matches any number (including 0) of whitespace characters.
* `:`: Matches the colon character.
* `[0-9]*`: Matches any number of digits (0–9).
* `\.?`: Optionally matches a decimal point (`.`).

Combine `cat` and `grep` with a pipe to extract the target data:

```bash
cat Bitcoinprice.txt | grep -oE "\"price\"\s*:\s*[0-9]*\.?[0-9]*"

```

---

### Summary

* Pipes are commands in Linux that allow you to use the output of one command as the input of another.
* You can combine commands like `sort` and `uniq` to organize strings and text file contents.
* You can pipe command outputs into tools like `grep` to extract specific components of text or URL data.
