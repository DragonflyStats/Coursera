
#### Question 1
What is the output of the following code?

<pre><code>
x="Go"

if(x=="Go"):

  print('Go ')

else:

  print('Stop')

</code></pre>


#### Options

A. Go Mike

B. Mike

C. Stop Mike

Correct

---------------------------------------------------

### Question 2
What is the result of the following lines of code?

<pre><code>
x=1
x>-5
</code></pre>


#### Options

A. **CORRECT** True

B. False


-----------------------------------------------

### Question 3
What is the output of the following few lines of code?

<pre><code>
x=0
while(x<2):
    print(x)
    x=x+1   
</code></pre>

#### Options

* Option A
<pre><code>
0

1
</code></pre>

* Option B
<pre>
0

1

2
</pre>

* Option C
<pre>
0

1

3

4
</pre>

#### Explanation

The output of this code will be: ***Option A***
<pre>
0

1
</pre>

* The while loop starts with x equal to 0. It prints x and then increments x by 1.
* This continues until x is no longer less than 2. So it prints 0 first, then 1, and exits the loop.

--------------------------------------------------------------------

### Question 4

What is the result of running the following lines of code ?

<pre><code>
class Points(object):
  def __init__(self,x,y):

    self.x=x
    self.y=y

  def print_point(self):

    print('x=',self.x,' y=',self.y)

</code></pre>

1 / 1 point

x=1; 


 x=1 y=2


y=2

Correct
correct

-----------------------------------------------------

#### Question 5
What is the output of the following few lines of code?

<pre><code>
for i,x in enumerate(['A','B','C']):
    print(i+1,x)
</code></pre>
1 / 1 point

1 A

2 B

3 C


0 A

1 B

2 C

<pre>
0 AA

1 BB

2 CC
</pre>

Correct
Correct


------------------------------------------------------

### Question 6
What is the result of running the following lines of code ?

<pre><code>
class Points(object):
  def __init__(self,x,y):

    self.x=x
    self.y=y

  def print_point(self):

    print('x=',self.x,' y=',self.y)

</code></pre>

 x=2 y=2


 x=1 y=2


 x=1 y=1

When you create an instance p1 of the Points class with "A" and "B" as arguments, the print_point method is called, and it prints the values of self.x and self.y.

-------------------------------------------------------------

### Question 7
Consider the function delta, when will the function return a value of 1?

<pre><code>
def delta(x):
  if x==0:
    y=1
  else:
    y=0
  return(y)
</code></pre>

#### Explanation

The function delta(x) will return a value of 1 when the input x is equal to 0.

In other words, if you call delta(0), the function will return 1. For any other value of x, the function will return 0.

 When the input is anything but 0


 When the input is 1


 Never


 When the input is 0

Correct
Correct

---------------------------------------------------------

#### Question 8
What is the output of the following lines of code?

<pre><code>
a=1

def do(x):
    return(x+a)

print(do(1))
</code><,/pre>

  
A. 0
  


1


NameError: name 'a' is not defined

#### Explanation
correct, the value of a in the global scope will be used

----------------------------------------------------

#### Question 9
Write a function name add that takes two parameter a and b, then return the output of  <tt>a+b</tt>a  
(Do not use any other variable! You do not need to run it. Only write the code about how you define it.)

0 / 1 point
1
Reset
Incorrect
Expected method 'add' to be defined as:

def add(a, b):
   ...


  9.
Question 9
Which three of the following functions will perform the addition of two numbers without any error? [Select three.]


def add(a, b):

      return(sum(a, b)



def add(a, b):

    return(a+b)



def add(a, b):

 c = a+b

 return(c)


* Optiond D
<pre><code>
def add(a, b):

     return(sum((a, b)))
</code></pre>



----------------------------------------------------------------------------------------------------

#### Question 10

Why is it best practice to have multiple except statements with each type of error labeled correctly?

A. **Incorrect** Ensure the error is caught so the program will terminate
  
B. In order to know what type of error was thrown and the location within the program
  
C. To skip over certain blocks of code during execution
  
D. It is not necessary to label errors

