**Weight Lifting Exercise Quality Prediction**

This project applies supervised machine learning to wearable accelerometer telemetry to classify not just *which* exercise is being performed, but *how well* it is executed. Using data from the Groupware@LES Weight Lifting Exercises dataset (Velloso et al., 2013), six participants performed unilateral dumbbell biceps curls under five conditions: exact technical specification (**Class A**) and four common execution errors (**Classes B–E**, such as throwing elbows forward, lifting or lowering only halfway, and throwing hips forward).

### Data Preprocessing & Feature Engineering

* **Dataset Scope:** The raw dataset contains 19,622 training observations and 20 unseen test cases across 160 variables collected from sensors on the belt, forearm, arm, and dumbbell.
* **Dimensionality Reduction:** Exploratory profiling revealed that 100 columns contained over 95% missing values (`NA`, `#DIV/0!`, or empty strings), representing window-level summary statistics (such as skewness, kurtosis, and min/max amplitudes). Dropping those sparse columns alongside the first seven administrative and timestamp metadata fields (`V1`, `user_name`, timestamps, and window indices) prevented temporal leakage and left **52 clean, continuous sensor predictors**.
* **Standardization:** Predictors were centered and scaled prior to model training, and near-zero variance checks confirmed all 52 retained sensor streams carried active signal.

### Modeling & Validation Strategy

* **Validation Design:** The cleaned training set was partitioned into a training subset and a holdout validation subset, paired with **5-fold cross-validation** via the `caret` package to balance variance reduction with computational efficiency.
* **Algorithm Comparison:** A baseline Classification Tree (`rpart`) achieved roughly **49.8%** accuracy, failing to capture complex multi-axial sensor interactions. An ensemble **Random Forest** classifier (`rf`, 250 trees) resolved these non-linear relationships and achieved **~99.4% out-of-sample accuracy** on the holdout validation set, corresponding to an expected out-of-sample error rate of **~0.6%**.
* **Key Predictors:** Variable importance analysis showed that belt orientation (`roll_belt`, `yaw_belt`, `pitch_belt`) and dumbbell spatial metrics (`magnet_dumbbell_z`, `pitch_dumbbell`) provided the strongest discriminatory power between proper form and execution errors.

### Deliverables

The final Random Forest pipeline was used to generate predictions for the 20 test cases in `pml-testing.csv` and compiled into a reproducible R Markdown (`Practical_Machne_Learning.Rmd`) and HTML report hosted via GitHub Pages.
