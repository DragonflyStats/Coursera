
### Question 1
Consider the tuple <tt>A=((1),[2,3],[4])</tt>, that contains a tuple and list. 
What is the result of the following operation A[2] ?

A. **CORRECT** [4]

B. [2,3]

C. 1

#### Explanation

correct, the index 2 corresponds to the third element in the tuple, which contains another list.

-----------------------------------------------------------------

### Question 2
Consider the tuple  A=((1),[2,3],[4]), that contains a tuple and list. 
What is the result of the following operation A[2][0]?

A. **CORRECT** 4

B. [4]

C. 1

#### Explanation

correct, A[2] corresponds to the third nested list; we then access the only element of the list using the index 0 i.e. A[2][0].

--------------------------------------------------------------------------

### Question 2 (Variant)
Consider the tuple A=((11,12),[21,22]), that contains a tuple and list. What is the result of the following operation A[0][1]?

1 / 1 point

21


11


12

Correct
correct, A[0] corresponds to the first nested tuple; we then access the second element of the tuple using the index 1 i.e A[0][1].

--------------------------------------------------------------------------

### Question 3 (Variant)

The method append does the following:

A. **CORRECT**adds one element to a list
B. merges two lists or insert multiple elements to a list 

#### Explanation

correct, append-only adds one element.

--------------------------------------------------------------------------

### Question 3 (Variant)
True or false: after applying the following method, <tt>L.append(['a','b'])</tt>, the following list will only be one element longer.


A. **CORRECT** True
B. False

Correct
append only adds one element to a list

--------------------------------------------------------------------------

### Question 4

Consider the following list : <tt>A=["hard rock",10,1.2]</tt>

What will list A contain after the following command is run: del(A[0]) ?

0 / 1 point

A. [10,1.2]
B. **INCORRECT** ["hard rock",10,1.2]
C. ["hard rock",10]

Incorrect
* we will delete element zero

--------------------------------------------------------------------------
### Question 5
If A is a list what does the following syntax do: B=A[:] ?


A. assigns list A to list B
B. **CORRECT** variable B references a new copy or clone of the original list A

Correct
correct

--------------------------------------------------------------------------
### Question 5

What is the syntax to clone the list A and assign the result to list B ?

A. B=A
B. **CORRECT** B=A[:]

--------------------------------------------------------------------------
### Question 6
What is the result of the following: <tt>tlen(("disco",10,1.2, "hard rock",10))</tt> ?

A. 5
B. 6
C. 0

#### Explanation
* There are 5 elements in the tuple so the function len returns 5

--------------------------------------------------------------------------
### Question 7
Consider the following dictionary:

<tt>{ "The Bodyguard":"1992", "Saturday Night Fever":"1977"}</tt>

select  the values



A. **CORRECT** "1977"

B. **CORRECT** "1992"

C. "The Bodyguard"

D. "Saturday Night Fever"

#### Explanation

* "The Bodyguard" and "Saturday Night Fever" are keys
* "1977" and "1992" are values



--------------------------------------------------------------------------
### Question 8
The variable  <tt>release_year_dict</tt> is a Python Dictionary, what is the result of applying the following method: release_year_dict.keys() ?


A. **CORRECT** retrieve the keys of the dictionary
B. retrieves, the values of the dictionary 

#### Explanation

correct, the method returns the keys 

--------------------------------------------------------------------------
### Question 9
Consider the Set: <tt>V={'A','B'}</tt>, what is the result of <tt>V.add('C')</tt>?

#### Explanation

A. **INCORRECT** {'A','B'}
B. **CORRECT** {'A','B','C'}
C. error 

Incorrect
incorrect, the method add modifies the set. 

--------------------------------------------------------------------------
### Question 10

What is the result of the following: <tt>'1' in {'1','2'}</tt> ?

A. **CORRECT** True
B. False

Incorrect
incorrect, this operation only returns a true when the element is in a set

