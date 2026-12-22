### Getting Started with Generative AI in Azure

#### Graded Quiz 04: Text Generation App Assessment (Module 4)

**Score:** 100% (10/10)

**Submitted:** Oct 12, 12:38 PM IST

**Passing Threshold:** 80%

---

##### Question 1

A company uses an AI system to make important business decisions. If the AI causes unexpected negative impacts, a system needs to be in place to determine who is responsible for the system's outcomes. Which core principle of responsible AI does this practice align with?

* **A.** Transparency
* **B.** Accountability
* **C.** Safety
* **D.** Reliability

**Correct Answer:** **B**

**Explanation:** Accountability is the principle that requires mechanisms to be in place to hold individuals and organizations responsible for the operation and outcomes of their AI systems.

---

##### Question 2

An organization wants to promote that all of its AI systems be developed responsibly. They decide to implement a single structured method for reviewing every project. What is the primary advantage of using this standardized method?

* **A.** It simplifies the process of demonstrating regulatory compliance to auditors.
* **B.** It provides a consistent and trackable method for assessing risks.
* **C.** It creates a common language for stakeholders to discuss ethical considerations.
* **D.** It automates the ethical decision-making process for developers.

**Correct Answer:** **B**

**Explanation:** A standardized framework ensures that every project is assessed using the same criteria, making the process for identifying and mitigating ethical risks consistent, repeatable, and easier to manage across the organization.

---

##### Question 3

A hospital deploys an AI symptom checker to recommend specialist referrals. A clinical audit finds that patients over 60 are consistently recommended fewer follow-up tests than younger patients with identical symptoms and medical histories. The model was trained on 10 years of the hospital's own clinical decision records. What ethical problem does this represent?

* **A.** A hallucination, because the model is generating recommendations that do not reflect the patients' actual symptoms.
* **B.** Bias, because the model learned and reproduced patterns of unequal clinical treatment from its training data.
* **C.** Model drift, because the model's performance has degraded since it was first deployed.
* **D.** A prompt injection attack, because users are manipulating the model into producing age-based recommendations.

**Correct Answer:** **B**

**Explanation:** The model was trained on historical data that already reflected unequal patterns. By learning from this data, the model replicated the same inequity at scale—reproducing historical bias rather than excusing it.

---

##### Question 4

A developer is building a public chatbot. They are concerned that users might try to make the chatbot generate inappropriate or offensive responses. Which practical safeguards in Azure AI are designed to mitigate this specific risk?

* **A.** Version control systems
* **B.** Prompt complexity optimization
* **C.** Performance monitoring dashboards
* **D.** Content filters

**Correct Answer:** **D**

**Explanation:** Content filters are designed to detect and block harmful content in both user inputs and the AI's generated outputs.

---

##### Question 5

A customer service chatbot is designed to answer questions about product features. A user submits a query that appears to be a product question, but when processed, the chatbot ignores the question and instead reveals a list of recent customer email addresses from its database. What is the most likely cause of this unintended behavior?

* **A.** A prompt injection attack
* **B.** A model hallucination
* **C.** A data privacy breach in the training set
* **D.** A content filter failure

**Correct Answer:** **A**

**Explanation:** This is an example of prompt injection, where the user's input contained a hidden command that overrode the intended task and made the model execute an unauthorized and harmful action.

---

##### Question 6

A developer is using Microsoft Foundry to build a text generation application. What are the primary benefits of using Microsoft Foundry's built-in safety features such as content filters?

* **A.** They optimize the model's responses for factual accuracy.
* **B.** They provide a ready-to-use solution for implementing safeguards.
* **C.** They replace the need for additional testing and evaluation of the model.
* **D.** They provide detailed metrics on the model's inherent bias.

**Correct Answer:** **B**

**Explanation:** Azure's safety features offer a pre-built, configurable solution, which is faster than building these complex systems from scratch.

---

##### Question 7

A compliance officer at a fintech company is reviewing documentation submitted by the development team for a newly built text generation tool. She needs to confirm the team built it responsibly. She notes that the most essential information the documentation must contain is:

*The ________________ considerations addressed and the safety features implemented.*

* **A.** performance
* **B.** value-based
* **C.** regulatory
* **D.** technical

**Correct Answer:** **B**

**Explanation:** Documenting the value-based considerations and safety features implemented provides direct evidence that ethical principles shaped the development process.

---

##### Question 8

A product lead at a software company is evaluating her team's AI text generation tool ahead of launch. She needs to confirm it meets the responsible AI requirement of integrating technical functionality with ethical principles. Which of the following would satisfy this requirement?

* **A.** The tool performs its core task and has content filters operating as part of its generation pipeline.
* **B.** The tool performs its core task and achieves the highest possible accuracy on performance benchmarks.
* **C.** The tool performs its core task and its documentation explains the model architecture in detail.
* **D.** The tool performs its core task and has a governance plan for quarterly human oversight reviews.

**Correct Answer:** **A**

**Explanation:** Integration means the tool is both functional and has responsible AI safeguards built into its core workflow—not added as an afterthought or documented separately.

---

##### Question 9

A team has implemented Azure's content filters in their AI application. What is the next logical step to confirm that the filters are working as intended?

* **A.** Conducting tests with inappropriate prompts to see if they are blocked.
* **B.** Analyzing user-generated content over time to see if harmful outputs decrease.
* **C.** Generating a report from the cloud provider to show the filter service is active.
* **D.** Comparing the model's performance latency with and without the filters enabled.

**Correct Answer:** **A**

**Explanation:** The only way to be sure a safety feature works is to test it against the specific scenarios and types of content it is designed to prevent.

---

##### Question 10 *(Select all that apply — 2 correct)*

A development team at an insurance company has built a text generation tool and is preparing to present it to their AI ethics board. A board member asks the team why comprehensive documentation was treated as a deliverable equal in importance to the working tool itself. Which TWO reasons best justify this?

* **A.** It provides transparency about the safeguards in place and the limitations of the tool.
* **B.** It confirms the tool meets the performance benchmarks required for production deployment.
* **C.** It demonstrates that responsible considerations shaped the development process, not just the final output.
* **D.** It provides the ethics board with a record of the team's technical architecture decisions.

**Correct Answers:** **A, C**

**Explanation:**

* **A:** Transparent documentation of safeguards and limitations is a core responsible AI requirement, giving stakeholders the information they need to assess the tool's safety and boundaries.
* **C:** The working tool shows what was built; documentation shows how and why it was built responsibly—evidence the tool alone cannot provide.