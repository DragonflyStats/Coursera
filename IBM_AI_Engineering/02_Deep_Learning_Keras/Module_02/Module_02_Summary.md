## Module 2

**Module 2: Basics of Deep Learning** (from IBM's *Introduction to Deep Learning & Neural Networks with Keras*, Course 2 of 13 in the *IBM AI Engineering Professional Certificate*, taught by Alex Aklson, Ph.D.) transitions from forward propagation to the core mathematical and algorithmic mechanisms that allow neural networks to learn from errors, update their parameters, and overcome common training bottlenecks.

### 1. Optimization & Parameter Updating

* **Gradient Descent (5 min):** Explains how neural networks minimize prediction error by iteratively adjusting weights and biases in the direction of the steepest descent of the loss function. The lesson covers the intuition behind cost surfaces, learning rates, and how optimization guides a network toward optimal parameter values.
* **Backpropagation (8 min):** Details the backpropagation algorithm—the fundamental mechanism for training multi-layer artificial neural networks. Learners examine how the chain rule of calculus is applied to propagate error gradients backward from the output layer through hidden layers, computing each weight's contribution to the total error so gradient descent can update parameters accurately.
* **Lab — Backpropagation (30 min):** Translates the theory into hands-on code. Learners implement and trace backpropagation steps directly, observing how prediction errors are calculated, how gradients flow backward across layers, and how iterative weight updates progressively reduce model error.

### 2. Deep Training Challenges & Activation Functions

* **Vanishing Gradient (2 min):** Introduces one of the primary obstacles in training deep multi-layer networks—the vanishing gradient problem. The lesson explains why multiplying small derivative values across many layers causes gradients to shrink exponentially toward zero, effectively halting learning in earlier layers of the network.
* **Activation Functions (5 min):** Surveys activation functions as a practical architectural solution to the vanishing gradient problem. Learners compare the behavior, strengths, and limitations of different activation functions (such as Sigmoid, Tanh, and ReLU) and examine how careful activation function selection preserves gradient flow during backpropagation.
* **Lab — Vanishing Gradient and Activation Functions (20 min):** Provides direct experimental observation of how different activation functions affect gradient magnitudes and training dynamics. Through hands-on exercises, learners see how switching activation functions alters learning efficiency and prepares them to design deeper, more trainable neural network architectures.

### 3. Review & Assessment

* **Practice Quiz:** Reinforced by **Practice Quiz: Basics of Deep Learning** (10 min), testing conceptual understanding of gradient descent, backpropagation, the vanishing gradient problem, and activation functions.
* **Graded Assessment:** Concludes with the **Module 2 Graded Quiz: Basics of Deep Learning**, verifying readiness to transition from manual neural network mechanics to high-level deep learning frameworks such as **Keras** in Module 3.
