### Getting Started with Generative AI in Azure

#### Graded Quiz 03: Module 3 Evaluation

*(Previously submitted attempt: 90% on Oct 12, 1:13 PM IST — passing threshold: 80%)*

---

##### Question 1

When building the framework for a personalized news summarizer using Azure tools, what should be decided first?

* **A.** Buying advertising space for promoting the summarizer.
* **B.** Scheduling daily system maintenance windows.
* **C.** Establishing which inputs and outputs the application will support.
* **D.** Training a model with advanced data before choosing a task.

**Correct Answer:** **C**

**Explanation:** Defining the application's scope—specifically the inputs it will accept and the outputs it needs to produce—establishes the foundation for choosing the right model, designing the API, and building the rest of the framework.

---

##### Question 2

Which Microsoft Foundry component is most important for powering the text generation logic in a new application?

* **A.** Python SDK
* **B.** Azure Blob Storage
* **C.** A deployed model from the Model Catalog
* **D.** Chat Playground

**Correct Answer:** **C**

**Explanation:** The deployed model from the Model Catalog is the core AI engine that receives prompts via the API and generates contextual text responses.

---

##### Question 3 *(Select all that apply — 2 correct)*

A team has developed the initial version of a Microsoft Foundry-powered text generator for customer service emails. Before opening the application to user feedback, they want to verify that outputs are accurate, appropriate, and ready for real-world use. Which of the following approaches would effectively help validate the application's output quality at this stage?

* **A.** Entering a diverse set of realistic customer queries to check whether the generated replies are accurate and appropriate.
* **B.** Checking the text generator's response time by running large batches of queries through the system.
* **C.** Comparing a sample of generated replies against high-quality, approved customer service emails written by the support team.
* **D.** Confirming that the application's output length is consistent across all generated responses.

**Correct Answers:** **A, C**

**Explanation:**

* **A:** Testing with realistic, varied inputs is one of the most direct ways to evaluate whether the application is ready for real users.
* **C:** Benchmarking generated outputs against known, approved examples gives the team a concrete quality standard to measure against.

---

##### Question 4

A team uses Microsoft Foundry to power an app that produces short stories. One story has missing details and some confusion in the middle. The developer wants to improve the story output. Which revision best demonstrates prompt engineering?

* **A.** Adjusting the temperature and maximum token settings in the model configuration.
* **B.** Modifying the post-processing script to reorganize the story structure.
* **C.** Adding an external dataset with similar short stories to the model’s training data.
* **D.** Updating the prompt to include extra context and important story elements.

**Correct Answer:** **D**

**Explanation:** Prompt engineering focuses on refining the input instructions—adding clearer context, constraints, and key details directly inside the prompt—to guide the model toward a better output without changing model weights or parameters.

---

##### Question 5 *(Select all that apply — 2 correct)*

When updating a Microsoft Foundry-powered text generator, which actions are most effective for validating its performance and ensuring its quality?

* **A.** Fix issues found in output before wide release.
* **B.** Run tests with varied input prompts and review if results match needs.
* **C.** Rely on user feedback without analyzing model outputs directly.
* **D.** Update documentation after a major release not on an ongoing basis.

**Correct Answers:** **A, B**

**Explanation:**

* **A:** Resolving output defects before broad rollout prevents poor user experiences in production.
* **B:** Systematically testing with varied prompts verifies that the updated generator meets quality expectations across different scenarios.

---

##### Question 6

After fine-tuning a model, the application's text responses become more precise for company reports. What direct benefit has fine-tuning provided?

* **A.** The application now produces longer summaries that include unrelated industry news.
* **B.** The text responses provide more accurate company-specific content.
* **C.** The text responses now incorporate advanced formatting and layout features.
* **D.** The model’s responses offer more writing styles for general communications.

**Correct Answer:** **B**

**Explanation:** Fine-tuning allows the model to generate text that better matches the company’s specific needs, terminology, and domain expertise.

---

##### Question 7

A developer wants feedback on their deployed Azure text generation tool. Which process best helps them understand if the tool is helpful in practice?

* **A.** Gathering end user opinions after trial use to determine if responses meet user needs.
* **B.** Documenting latency for requests compared to previous model versions.
* **C.** Analyzing system error logs generated during testing cycles.
* **D.** Reviewing system usage statistics to determine overall levels of engagement.

**Correct Answer:** **A**

**Explanation:** While latency, error logs, and usage counts measure operational metrics, direct end-user feedback after trial use reveals whether the generated text is actually helpful and meets real-world needs.

---

##### Question 8 *(Select all that apply — 2 correct)*

Which elements are fundamental to designing a basic text generation application framework?

* **A.** Deciding input and output formats.
* **B.** Prioritizing visual branding before application logic is complete.
* **C.** Writing advanced deployment scripts first.
* **D.** Outlining main application features and workflow.

**Correct Answers:** **A, D**

**Explanation:**

* **A:** Defining input and output formats ensures the application and API structure handle data cleanly.
* **D:** Outlining main features and workflow guides architecture, model integration, and testing before branding or deployment scripting.

---

##### Question 9 *(Select all that apply — 2 correct)*

A product manager wants to continuously advance the capabilities of a text generation application. Which strategies are advisable in this case?

* **A.** Evaluate the application on routine queries without including challenging scenarios.
* **B.** Seek structured input from users to discover any problems or misunderstandings.
* **C.** Avoid making prompt or parameter changes unless a major error is reported.
* **D.** Test different parameters and prompt versions to find the most effective outcome.

**Correct Answers:** **B, D**

**Explanation:**

* **B:** Gathering structured user feedback uncovers edge cases, misunderstandings, and areas for ongoing improvement.
* **D:** Experimentation with different configurations and prompt versions leads to better performance across a variety of situations.

---

##### Question 10

A project team deploys a Microsoft Foundry-based text generator and reviews its first round of results. What is the most reliable way to determine if the application needs further enhancement?

* **A.** Comparing the application's generated text with the project’s clarity and style guidelines.
* **B.** Gathering opinions from team members after the initial review is complete.
* **C.** Calculating the total number of text generations completed during the first test cycle.
* **D.** Recording the average server response time for each output provided during testing.

**Correct Answer:** **A**

**Explanation:** Evaluating generated outputs directly against objective project guidelines (clarity, accuracy, and style) provides a reliable, repeatable benchmark for identifying where further refinement is needed.
