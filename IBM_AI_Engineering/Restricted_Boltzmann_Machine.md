A Restricted Boltzmann Machine (RBM) is a two-layer, unsupervised generative stochastic neural network used to learn probability distributions over input datasets, extract latent features, and generate synthetic data samples.
Core Architecture
 * Bipartite Graph Structure: An RBM consists of two layers—a visible layer (v) that receives raw input features, and a hidden layer (h) that captures latent dependencies—connected by symmetric, undirected weights (W).
 * "Restricted" Connectivity: Unlike standard Boltzmann machines, RBMs prohibit intra-layer connections (no visible-to-visible or hidden-to-hidden connections). Every visible unit connects only to hidden units, making neurons in one layer conditionally independent given the state of the other layer.
How It Works
 * Energy-Based Modeling: RBMs assign an "energy" score to every possible configuration of visible and hidden units. During training, the network adjusts its weights and biases to lower the energy of observed training patterns and raise the energy of unobserved patterns.
 * Bidirectional Inference & Reconstruction:
   * Forward Pass (Positive Phase): Input data activates the hidden units to produce a compressed latent representation.
   * Backward Pass (Negative Phase): The hidden units reconstruct the visible input data.
 * Contrastive Divergence (CD): Weights are updated by minimizing the difference between the original input distribution and the reconstructed distribution using Gibbs sampling and Contrastive Divergence.
Key Applications
 * Synthetic Data & Minority Class Generation: By learning the underlying probability distribution of a dataset, RBMs can sample new, realistic data points to augment imbalanced datasets.
 * Dimensionality Reduction & Feature Extraction: Compresses high-dimensional inputs into meaningful lower-dimensional binary or real-valued hidden representations.
 * Collaborative Filtering: Widely used in recommender systems (notably the Netflix Prize) to predict missing user-item ratings.
 * Deep Belief Networks (DBNs): Stacked RBMs serve as greedy layer-wise pre-training building blocks for deeper neural architectures.
