The user didn't specify which single activation function to implement, so ReLU and Sigmoid are the two most foundational choices to demonstrate—covering both piecewise thresholding and smooth probabilistic curves. Below is a clean, self-contained Python script using numpy and matplotlib that implements both functions from scratch, evaluates them on sample inputs, and plots them side-by-side.
import matplotlib.pyplot as plt
import numpy as np


# 1. Implement the activation functions
def sigmoid(x):
    return 1 / (1 + np.exp(-x))


def relu(x):
    return np.maximum(0, x)


# 2. Evaluate on sample numbers
sample_inputs = np.array([-3.0, -1.0, 0.0, 1.0, 3.0])

print("Sample Inputs:  ", sample_inputs)
print("Sigmoid Outputs:", np.round(sigmoid(sample_inputs), 4))
print("ReLU Outputs:   ", relu(sample_inputs))

# 3. Generate data and plot both functions
x = np.linspace(-6, 6, 400)

fig, (ax1, ax2) = plt.subplots(1, 2, figsize=(10, 4))

# Plot Sigmoid
ax1.plot(x, sigmoid(x), color="royalblue", linewidth=2)
ax1.scatter(sample_inputs, sigmoid(sample_inputs), color="crimson", zorder=5)
ax1.set_title("Sigmoid Activation")
ax1.axhline(0, color="black", linewidth=0.8, linestyle="--")
ax1.axvline(0, color="black", linewidth=0.8, linestyle="--")
ax1.grid(True, alpha=0.3)

# Plot ReLU
ax2.plot(x, relu(x), color="seagreen", linewidth=2)
ax2.scatter(sample_inputs, relu(sample_inputs), color="crimson", zorder=5)
ax2.set_title("ReLU Activation")
ax2.axhline(0, color="black", linewidth=0.8, linestyle="--")
ax2.axvline(0, color="black", linewidth=0.8, linestyle="--")
ax2.grid(True, alpha=0.3)

plt.tight_layout()
plt.show()

Sample Console Output
Sample Inputs:   [-3.  -1.   0.   1.   3. ]
Sigmoid Outputs: [0.0474 0.2689 0.5    0.7311 0.9526]
ReLU Outputs:    [0.  0.  0.  1.  3. ]

How It Works
 * Vectorized Math: Using np.exp() and np.maximum() allows both sigmoid() and relu() to accept either a single scalar float or an entire NumPy array of numbers at once.
 * Sample Markers: ax.scatter() plots the exact five test points directly onto each curve as red dots so you can visually verify the printed console values against the graph.
