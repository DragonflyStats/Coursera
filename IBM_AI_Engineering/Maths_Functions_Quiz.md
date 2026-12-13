Here are the exact answers, option positions, and brief explanations for all 10 neural network and backpropagation questions:
Question 1
Which algorithm updates the weights and biases in a neural network by minimizing the cost function through iterative steps?
 * Options:
   * A (1st) — Vanishing gradient algorithm
   * B (2nd) — Gradient descent algorithm
   * C (3rd) — Logistic descent algorithm
   * D (4th) — Activation function algorithm
 * Correct Answer: B (2nd option) — Gradient descent algorithm
 * Explanation: Gradient descent iteratively adjusts weights and biases in the opposite direction of the cost function's gradient to minimize prediction error.
Question 2
For a cost function, J = \sum (z_i - w x_i - b)^2, that we would like to minimize, which of the following expressions represent updating the parameter, w, using gradient descent?
 * Options:
   * A (1st) — w \rightarrow w + \eta \cdot \partial J/\partial w
   * B (2nd) — w \rightarrow w - \eta \cdot b \cdot \partial J/\partial w
   * C (3rd) — w \rightarrow w + b - \eta \cdot \partial J/\partial w
   * D (4th) — w \rightarrow w - \eta \cdot \partial J/\partial w
 * Correct Answer: D (4th option) — w \rightarrow w - \eta \cdot \partial J/\partial w
 * Explanation: Gradient descent updates each parameter by subtracting the learning rate (\eta) multiplied by the partial derivative of the cost function with respect to that parameter (\partial J / \partial w).
Question 3
While reviewing a chart of an activation function, you see a function that outputs zero for all negative inputs and returns the input itself for positive values. What type of activation function is this?
 * Options:
   * A (1st) — Linear function
   * B (2nd) — Softmax function
   * C (3rd) — Sigmoid function
   * D (4th) — ReLU function
   * E (5th) — Hyperbolic tangent function
 * Correct Answer: D (4th option) — ReLU function
 * Explanation: The Rectified Linear Unit (ReLU) is defined as f(x) = \max(0, x), outputting 0 when x < 0 and x when x \ge 0.
Question 4
You're analyzing an activation function that outputs values between -1 and 1 and has an S-shaped curve centered at the origin. Which activation function does this describe?
 * Options:
   * A (1st) — Binary step function
   * B (2nd) — Sigmoid function
   * C (3rd) — Hyperbolic tangent function
   * D (4th) — ReLU function
 * Correct Answer: C (3rd option) — Hyperbolic tangent function
 * Explanation: The hyperbolic tangent (\tanh) function maps real inputs to an origin-centered S-curve bounded within (-1, 1), whereas Sigmoid maps inputs to (0, 1).
Question 5
A data scientist is designing a neural network with 10 different categories for image classification. Where should they implement the softmax activation function in their architecture?
 * Options:
   * A (1st) — Input layer
   * B (2nd) — Output layer
   * C (3rd) — Custom-defined softmax operation layer
   * D (4th) — Hidden layer
 * Correct Answer: B (2nd option) — Output layer
 * Explanation: For multi-class classification across 10 mutually exclusive categories, Softmax is applied at the output layer to convert raw logits into a valid probability distribution summing to 1.
Question 6
What is the correct sequence of steps in the backpropagation training algorithm?
(Step a: Calculate error; Step b: Update weights/biases; Step c: Calculate network output via forward propagation; Step d: Repeat until error is below threshold.)
 * Options:
   * A (1st) — c, b, a, d
   * B (2nd) — a, c, b, d
   * C (3rd) — c, a, b, d
   * D (4th) — a, b, c, d
 * Correct Answer: C (3rd option) — c, a, b, d
 * Explanation: Each training iteration performs forward propagation (c), computes the loss/error (a), propagates gradients backward to update weights and biases (b), and repeats until convergence (d).
Question 7
What is the primary cause of the vanishing gradient problem in deep neural networks?
 * Options:
   * A (1st) — Using too many hidden layers in the network architecture
   * B (2nd) — Setting the learning rate too high during training
   * C (3rd) — Gradients becoming exponentially smaller as they propagate backward through layers with saturating activation functions
   * D (4th) — Using insufficient training data for the network complexity
 * Correct Answer: C (3rd option) — Gradients becoming exponentially smaller as they propagate backward through layers with saturating activation functions
 * Explanation: Applying the chain rule repeatedly across many layers with saturating activations (like Sigmoid or \tanh, whose derivatives are < 1) multiplies small fractional derivatives together, shrinking earlier-layer gradients toward zero.
Question 8
In a simple neural network implementation, what is the correct mathematical relationship for computing the gradient of the loss function with respect to a weight connecting neuron i to neuron j?
 * Options:
   * A (1st) — \partial L/\partial w_{ij} = \partial L/\partial a_j \times \partial a_j/\partial w_{ij}
   * B (2nd) — \partial L/\partial w_{ij} = \partial L/\partial z_j \times \partial w_{ij}/\partial z_j
   * C (3rd) — \partial L/\partial w_{ij} = \partial L/\partial z_j \times \partial z_j/\partial a_j \times \partial a_j/\partial w_{ij}
   * D (4th) — \partial L/\partial w_{ij} = \partial L/\partial a_j \times \partial a_j/\partial z_j \times \partial z_j/\partial w_{ij}
 * Correct Answer: D (4th option) — \partial L/\partial w_{ij} = \partial L/\partial a_j \times \partial a_j/\partial z_j \times \partial z_j/\partial w_{ij}
 * Explanation: By the chain rule from loss L \rightarrow activation a_j \rightarrow pre-activation weighted sum z_j \rightarrow weight w_{ij}, the gradient decomposes cleanly into \frac{\partial L}{\partial a_j} \times \frac{\partial a_j}{\partial z_j} \times \frac{\partial z_j}{\partial w_{ij}}.
Question 9
You're experimenting with different activation functions in a 20-layer neural network. After training, you notice that networks using sigmoid activation learn much slower than those using ReLU. What explains this difference?
 * Options:
   * A (1st) — Sigmoid functions require more computational resources than ReLU functions
   * B (2nd) — ReLU functions provide better feature representation than sigmoid functions
   * C (3rd) — ReLU functions maintain stronger gradient flow through deep networks compared to sigmoid functions
   * D (4th) — Sigmoid functions cause overfitting more readily than ReLU functions
 * Correct Answer: C (3rd option) — ReLU functions maintain stronger gradient flow through deep networks compared to sigmoid functions
 * Explanation: ReLU has a constant derivative of 1 for all positive inputs, avoiding the saturation and vanishing gradient slowdown that occurs across 20 layers of Sigmoid activations.
Question 10
In the mathematical formulation of a neural network neuron, which expression correctly represents the complete computation from inputs to output?
 * Options:
   * A (1st) — \text{output} = f(\sum(w_i \times x_i)) + b
   * B (2nd) — \text{output} = \sum(w_i \times f(x_i)) + b
   * C (3rd) — \text{output} = \sum(f(w_i \times x_i)) + b
   * D (4th) — \text{output} = f(\sum(w_i \times x_i) + b)
 * Correct Answer: D (4th option) — \text{output} = f(\sum(w_i \times x_i) + b)
 * Explanation: A neuron first computes the affine combination of weighted inputs plus bias, z = \sum(w_i \times x_i) + b, and then passes z through the non-linear activation function f(z).
Quick Answer Key
| Q# | Option Letter & Position | Correct Answer |
|---|---|---|
| Q1 | B (2nd) | Gradient descent algorithm |
| Q2 | D (4th) | w \rightarrow w - \eta \cdot \partial J/\partial w |
| Q3 | D (4th) | ReLU function |
| Q4 | C (3rd) | Hyperbolic tangent function |
| Q5 | B (2nd) | Output layer |
| Q6 | C (3rd) | c, a, b, d |
| Q7 | C (3rd) | Gradients becoming exponentially smaller as they propagate backward through layers with saturating activation functions |
| Q8 | D (4th) | \partial L/\partial w_{ij} = \partial L/\partial a_j \times \partial a_j/\partial z_j \times \partial z_j/\partial w_{ij} |
| Q9 | C (3rd) | ReLU functions maintain stronger gradient flow through deep networks compared to sigmoid functions |
| Q10 | D (4th) | \text{output} = f(\sum(w_i \times x_i) + b) |
Compact Sequence: 1: B | 2: D | 3: D | 4: C | 5: B | 6: C | 7: C | 8: D | 9: C | 10: D
