Here are the correct answers for Questions 1 through 5:
 * Question 1: Keras is a high-level API that facilitates fast development and quick prototyping of deep learning models. (2nd option)
   * Why: Keras is a user-friendly, high-level neural network API (which runs on top of low-level backends like TensorFlow, JAX, or PyTorch). PyTorch is an independent library that does not run on top of TensorFlow, and TensorFlow is not a cousin of Lua's Torch (PyTorch is).
 * Question 2: Keras (1st option)
   * Why: Keras is specifically designed as a high-level, human-friendly API that abstracts away low-level tensor operations, making deep learning accessible to beginners.
 * Question 3: The Sequential model (4th option)
   * Why: keras.Sequential allows you to build a neural network layer-by-layer in a simple, linear stack where each layer has one input tensor and one output tensor.
 * Question 4: Softmax activation function (4th option)
   * Why: Softmax converts a vector of raw scores (logits) into a probability distribution across multiple mutually exclusive classes, making it the standard output activation for multi-class categorical classification.
 * Question 5: Linear activation function (4th option)
   * Why: Predicting house prices is a regression task involving an unbounded continuous output, which requires a linear activation function (f(x) = x) in the final output layer.
Here are the correct answers for Questions 6 through 10:
 * Question 6: Categorical Cross-entropy (1st option)
   * Why: Categorical cross-entropy measures the difference between the true categorical label distribution and the predicted probability distribution produced by a Softmax output layer. (MSE and MAE are used for continuous regression tasks, and Binary Cross-entropy is used for two-class binary classification.)
 * Question 7: Mean Squared Error (MSE) (1st option)
   * Why: MSE quantifies the average squared difference between predicted and actual continuous values, whereas Precision, F1-score, and Accuracy are discrete classification metrics.
 * Question 8: loss='mean_squared_error', optimizer='adam', metrics=['mean_absolute_error'] (2nd option)
   * Why: House price prediction is a continuous regression task, which requires a regression loss function (mean_squared_error) and regression evaluation metric (mean_absolute_error) rather than cross-entropy losses or classification metrics.
 * Question 9: Accuracy score (1st option)
   * Why: When target classes are well-balanced, overall accuracy directly and reliably measures the proportion of correct predictions across the dataset.
 * Question 10: Reduced complexity and learning curve for model development (2nd option)
   * Why: Keras abstracts away low-level tensor and boilerplate operations with a clean, modular API, allowing newcomers to build and train neural networks much more quickly than writing raw TensorFlow or PyTorch code.
