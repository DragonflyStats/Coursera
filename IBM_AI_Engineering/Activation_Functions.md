In a purely mathematical sense, activation functions fall into two distinct categories based on whether they operate on a single number (scalar-to-scalar) or an entire list of numbers (vector-to-vector).
1. Element-Wise Functions (Sigmoid, Tanh, ReLU, Leaky ReLU, GELU, Swish)
These functions operate independently on each individual neuron's pre-activation value.
 * Input: A single real number x \in (-\infty, +\infty), often denoted as z. In a neural network, this number is the weighted sum plus bias of the preceding layer's outputs (z = \mathbf{w}^T\mathbf{a} + b).
 * Output: A single real number y \in \mathbb{R}, bounded or shaped by the specific function's range (domain-to-codomain mapping f: \mathbb{R} \to \mathbb{R}):
   * Sigmoid: Maps (-\infty, +\infty) \to (0, 1)
   * Tanh: Maps (-\infty, +\infty) \to (-1, 1)
   * ReLU: Maps (-\infty, +\infty) \to [0, +\infty)
   * Leaky ReLU: Maps (-\infty, +\infty) \to (-\infty, +\infty)
   * GELU / Swish: Maps (-\infty, +\infty) \to [-c, +\infty) (where -c is a small negative dip near x \approx -0.75 for GELU and x \approx -1.28 for Swish)
2. Vector-Wise Function (Softmax)
Unlike the others, Softmax cannot be computed on a single isolated number because it normalizes each value relative to all other values in the same layer.
 * Input: A vector of K real numbers \mathbf{z} = (z_1, z_2, \dots, z_K) \in \mathbb{R}^K, where K is the number of classes (often called logits).
 * Output: A probability vector of K real numbers \mathbf{p} = (p_1, p_2, \dots, p_K) \in (0, 1)^K subject to the constraint that all elements sum to 1:
   
