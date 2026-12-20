### Question 1
What is the result of the following lines of code?

<pre><code>
a=np.array([0,1])
b=np.array([1,0])
np.dot(a,b) 
</code></pre>


#### Options

A. 0

B. **INCORRECT** 1

C. **TRY** <tt>array([1,1])</tt>

The result of np.dot(a, b) for the given arrays a and b is 0.



Here's the breakdown: The dot product of two vectors [-1, 1] and [1, 1] is calculated as (-1*1) + (1*1) = -1 + 1 = 0.

-------------------------------------------------------------
### Question 2
What is the value of <tt>Z</tt> after the following code is run?

<pre><code>

X=np.array([[1,0],[0,1]])
Y=np.array([[0,1],[1,0]])
Z=X+Y
</code></pre>

A. **CORRECT** <tt>array([[1,1],[1,1]])</tt>

B. <tt>array([[1,0],[0,1]])</tt>

C. <tt>array([[0,1],[1,1]])</tt>

#### Explanation
* correct, the '+' corresponds to matrix addition

-------------------------------------------------------------
### Question 3
What values does the variable  out take if the following lines of code are run?

<pre><code>

X=np.array([[1,0,1],[2,2,2]]) 
out=X[0:2,2]
out
</code></pre>

A. array([1,0])

B. **CORRECT** array([1,2])

C. array([1,1])

Correct
correct, the first index corresponds to the rows the second index corresponds to the columns

-------------------------------------------------------------
### Question 4

What is the value of  Z after the following code is run?

<pre><code>
X=np.array([[1,0],[0,1]])
Y=np.array([[2,1],[1,2]]) 
Z=np.dot(X,Y)
</code></pre>

0 / 1 point

A. **CORRECT** array([[2,1],[1,2] ])
B. array([[2,0],[1,0]])
C. **INCORRECT** array([[3,1],[1,3] ])

Incorrect
incorrect, the dot function corresponds to matrix multiplication

-------------------------------------------------------------
### Question 5
Consider the following text file:  Example1.txt:

<pre>
This is line 1

This is line 2

This is line 3
</pre>
What is the output of the following lines of code?
<pre><code>

with open("Example1.txt","r") as File1:

    file_stuff=File1.readline ()

    print(file_stuff)

</code></pre>

0 / 1 point

This is line 1

B. **INCORRECT** ***Option B***
<pre>
This is line 1

This is line 2

This is line 3
</pre?

C. ***Option C***
<pre>
This is line 1

This is line 2
</pre>

### Explanation
* Incorrect for Option B - This would be the result if you used the method  readline to read one line of text.
* Incorrect for Option B -  This would be the output of the method read.

-------------------------------------------------------------
### Question 6
Consider the following line of code:

<pre><code>
with open(example1,"r") as file1:
</code></pre>

What mode is the file object in?

A. **CORRECT** read
B. write
C. append

#### Explanation
Correct, the mode is set to r for read.

-------------------------------------------------------------
### Question 7
What do the following lines of code do?


<pre><code>

with open("Example.txt","a") as writefile:
  
  writefile.write("This is line A\n")
  writefile.write("This is line B\n")

</code></pre>

A. **CORRECT** Append the file "Example.txt"
B. Read the file "Example.txt"
C. Write to the file “Example.txt”

What do the following lines of code do?

<pre><code>
    with open("Example.txt","w") as writefile: 

     writefile.write("This is line A\n") 

  writefile.write("This is line B\n")

</code></pre>



A. Read the file "Example.txt"
B. Write to the file "Example.txt"
C. Append the file "Example.txt"
D. Create a binary file "Example.txt"


<pre><code>
    with open("Example.txt","w") as writefile: 

     writefile.write("This is line A\n") 

  writefile.write("This is line B\n")

</code></pre>



A. Read the file "Example.txt"
B. Write to the file "Example.txt"
C. Append the file "Example.txt"
D. Create a binary file "Example.txt"

#### Explanation

The correct answer is B. Write to the file "Example.txt". This code opens the file "Example.txt" in write mode, writes two lines of text to it, and then closes the file. If the file already exists, it will be overwritten.

-------------------------------------------------------------
### Question 8

What do the following lines of code do?

<pre><code>
with open("Example3.txt","w") as file1: 

file1.write("This is line C\n") 

</code></pre>



A. error
B. Append the file "Example3.txt".
C. Read the file "Example3.txt".
D. Write to the file “Example.txt”.

The correct answer is D. Write to the file "Example.txt". These lines of code open the file "Example.txt" in write mode and write the line "This is line C\n" into it. If "Example.txt" already exists, its contents will be overwritten.

-------------------------------------------------------------
### Question 9

Given the dataframe df, how can you retrieve the element in the second row and first column?

A. df.iloc[1,0]

B. df.iloc[3,1]

C. df.iloc[2,0]

D. df.iloc[1,3]


The correct answer is A. df.iloc[1,0]. The iloc method in pandas is used for integer-location based indexing, with the first argument specifying the row index and the second argument specifying the column index. Since indexing starts at 0, df.iloc[1,0] retrieves the element in the second row and first column.

### Explanation
* remember Pandas is zero based

------------------------------------------------------------------

### Question 9

Consider the dataframe df. How would you access the element in the 1st row 3rd column

A. df.iloc[2,0]
B. df.iloc[1,3]
C. **CORRECT** df.iloc[0,2]

------------------------------------------------------------------

### Question 10


In the lab, you learned you could also obtain a series from a dataframe, df. Select the correct way to assign the column with the header Length to a Pandas series to the variable x.


A. x=df.[['Length']]
B. x=df[['Length']]
C. x=[df[‘Length’]]
D. x=df['Length']

The correct answer is D. x=df['Length']. This notation retrieves the column Length as a Pandas Series and assigns it to the variable x.



