#### Microsoft: Multimodal and Cross-Modal AI Integrations

##### Module 4 evaluation: Graded Quiz

**Score:** 100% (10/10)

**Submitted:** Nov 3, 7:19 PM GMT

**Passing Threshold:** 80%

---

##### Question 1

A social media platform is implementing a new accessibility feature where images uploaded by users are automatically analyzed, and a descriptive caption is provided as audio output in Spanish for visually impaired users. Given the need to convert visual data to text, translate the text, and then synthesize speech, which option accurately describes the necessary dependency and functional flow of Azure AI services to correctly implement this feature? Select the best answer.

* **A)** The Vision service creates a caption, and the Speech service translates and speaks it.
* **B)** The process starts with the Speech service to capture a voice command, and then translate it using the Language service.
* **C)** The Vision service generates a caption, which is translated by the Language service and read aloud by the Speech service.
* **D)** The Language service first determines the user's language, then the Vision service generates a caption.

**Correct Answer:** **C** *(1 / 1 point)*

**Explainer:** This sequence correctly processes the visual data first, then handles the language translation, and finally produces the audio output.

---

##### Question 2

A warehouse system is designed to use Azure AI services to scan shipping labels. The workflow is: 1) Read text from the label (OCR), 2) Identify the destination country, and 3) Check if the address is correctly formatted for that country. Given that the Language service cannot operate until the text data is available, what foundational role must the Azure AI Vision service perform as the first step in this dependent processing chain? Select the best answer.

* **A)** To validate the address provided in the image of the shipping label
* **B)** To determine the destination country on the label
* **C)** To translate the address in the label into another language
* **D)** To extract printed text from the image of the shipping label

**Correct Answer:** **D** *(1 / 1 point)*

**Explainer:** The Vision service's OCR capability is designed to extract text from images, which is the first step in this workflow.

---

##### Question 3

A team is designing a real-time transcription and translation service for live events, chaining the Speech service (for transcription) and the Language service (for translation). The system's primary non-functional requirement is low latency. To optimize the performance of this dependent, real-time multimodal application, which architectural choice provides the most efficient handling and transmission of the rapidly generated data between the two services? Select the best answer.

* **A)** Using a single-threaded process to handle both transcription and translation sequentially.
* **B)** Writing all transcription data to a database before sending it for translation.
* **C)** Streaming data between the Speech and Language services and using asynchronous calls.
* **D)** Processing the entire event's audio in one large batch at the end.

**Correct Answer:** **C** *(1 / 1 point)*

**Explainer:** Streaming allows translation to begin as soon as chunks of transcribed text are available, and asynchronous calls prevent the entire workflow from blocking while waiting for a service response, which is essential for low-latency, real-time performance.

---

##### Question 4

An application chains three services: Vision (for document OCR), Language (for entity recognition), and Speech (to vocalize the entities). Considering that the Speech service is responsible for generating audio output and requires text to do so, what is the specific, processed data that the Language service must pass as input to the Speech service for the final step of the workflow? Select the best answer.

* **A)** The confidence scores for the entity recognition
* **B)** A formatted string with the names of the extracted entities
* **C)** The full text of the original document containing the entities
* **D)** The JSON response object from the Language service API call

**Correct Answer:** **B** *(1 / 1 point)*

**Explainer:** The Language service outputs the identified entities as text, and this text is the direct input the Speech service needs to generate the audio.

---

##### Question 5

A developer is implementing a dependent workflow that chains three Azure AI services. The developer is concerned that a temporary network issue or brief service unavailability could cause an API call to fail, thereby breaking the entire dependent process. To architect a resilient system that can mitigate these common transient failures without halting the workflow, which implementation strategy should the developer prioritize? Select the best answer.

* **A)** Caching all API responses to avoid making calls in the future.
* **B)** Reporting a permanent failure to the user after the first error.
* **C)** Implementing a retry mechanism with exponential backoff for API calls that fail.
* **D)** Decreasing the timeout period for all API calls to fail faster.

**Correct Answer:** **C** *(1 / 1 point)*

**Explainer:** This strategy allows the application to automatically retry a failed request a few times, with increasing delays between retries, which is highly effective for recovering from temporary network issues.

---

##### Question 6

An implemented workflow transcribes audio with the Speech service and then summarizes the transcription with the Language service. The summaries are sometimes inaccurate. The developer needs to debug the workflow. What is a critical piece of information to log from the workflow to help diagnose the inaccuracy? Select the best answer.

* **A)** The total time taken for both API calls
* **B)** The API key used for the Language service
* **C)** The version of the SDK being used
* **D)** The full text transcription sent to the Language service

**Correct Answer:** **D** *(1 / 1 point)*

**Explainer:** By logging the intermediate data, the developer can determine if the problem is a poor transcription from the Speech service or a poor summary from the Language service.

---

##### Question 7

A museum is developing an interactive exhibit. Visitors can stand in front of an artifact, and a camera will capture their image. The system should describe what the person is wearing and translate this description into spoken Spanish. Which combination of Azure AI services is necessary to create this entire interactive experience? Select the best answer.

* **A)** Language service and Speech service
* **B)** Vision service and Language service
* **C)** Vision service and Audio service
* **D)** Vision service, Language service, and Speech service

**Correct Answer:** **D** *(1 / 1 point)*

**Explainer:** The Vision service is needed to generate the description, the Language service to translate it into Spanish, and the Speech service to speak the translated text.

---

##### Question 8

A developer is building the final component of a multimodal solution: a text-to-speech module. The requirement is for the audio to be generated with a specific British accent. When using the Speech service SDK to implement this, what must the developer specify in the configuration? Select the best answer.

* **A)** A custom lexicon file and the audio file format
* **B)** The language code en-GB in the text input
* **C)** The subscription key for the UK Azure region
* **D)** A voice name associated with a British accent

**Correct Answer:** **D** *(1 / 1 point)*

**Explainer:** The voice name directly controls the accent, language, and gender of the synthesized speech. Selecting an `en-GB` voice is the correct way to get a British accent.

---

##### Question 9

A developer is building an end-to-end translation app. A user speaks in English, and the app provides a written translation in French. The Language service is already implemented. The developer is now adding the initial speech capture module. What is a primary consideration when implementing the speech-to-text part of this solution? Select the best answer.

* **A)** Specifying the source language for the speech recognition engine.
* **B)** Formatting the final translated text for display on the screen.
* **C)** Choosing the correct French accent for the output.
* **D)** Ensuring the Language service is configured for English-to-French translation.

**Correct Answer:** **A** *(1 / 1 point)*

**Explainer:** To accurately transcribe speech, the recognition engine needs to know what language to listen for. Specifying the source language is a key configuration step.

---

##### Question 10

A global logistics company needs a system to process international shipping documents. The required functions are: 1) Scan a document and extract all text, 2) Identify sender's and recipient's addresses, and 3) Translate a specific section (handling instructions) into English. Considering these three distinct functional requirements, which combination of Azure AI services provides the necessary capabilities for all steps of this complex dependent workflow? Select the best answer.

* **A)** Vision service and Language service
* **B)** Vision service and OCR
* **C)** Language service and Speech
* **D)** Vision service and Speech service

**Correct Answer:** **A** *(1 / 1 point)*

**Explainer:** This solution correctly uses each service for its strength: Vision for image-to-text, and Language for both understanding the text content (identifying addresses) and translating a specific part of it.

---

##### Summary Key

| Question | Answer | Option Text |
| --- | --- | --- |
| **1** | **C** | The Vision service generates a caption, which is translated by the Language service and read aloud by the Speech service. |
| **2** | **D** | To extract printed text from the image of the shipping label |
| **3** | **C** | Streaming data between the Speech and Language services and using asynchronous calls. |
| **4** | **B** | A formatted string with the names of the extracted entities |
| **5** | **C** | Implementing a retry mechanism with exponential backoff for API calls that fail. |
| **6** | **D** | The full text transcription sent to the Language service |
| **7** | **D** | Vision service, Language service, and Speech service |
| **8** | **D** | A voice name associated with a British accent |
| **9** | **A** | Specifying the source language for the speech recognition engine. |
| **10** | **A** | Vision service and Language service |
