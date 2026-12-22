#### Microsoft: Multimodal and Cross-Modal AI Integrations

##### Module 2 evaluation: Graded Quiz

**Score:** 100% (10/10)

**Submitted:** Nov 3, 6:58 PM GMT

**Passing Threshold:** 80%

---

##### Question 1

A developer is building an image search engine. The goal is for users to type a description, and the engine finds the most relevant existing images from a large database. Which type of model is best suited for this core task of matching text to images? Select the best answer.

* **A)** A classification model that applies a fixed set of labels to each image for keyword-based searching
* **B)** A model trained to map descriptive text and visual content into a shared space for comparison
* **C)** A generative model that creates a new image from the text to use as a visual search query
* **D)** An object detection model that catalogs the items in each image for a component-based search

**Correct Answer:** **B**

**Explainer:** Models like CLIP are designed to understand the semantic relationship between text and images by mapping them into the same vector space, which is ideal for finding the best match for a descriptive query.

---

##### Question 2

A user enters the prompt "a car" into a text-to-image model and gets a very generic, uninteresting picture of a sedan. The user actually wanted a picture of a vintage red sports car driving on a coastal road at sunset. Which prompt engineering technique should the user apply? Select the best answer.

* **A)** Focus on using a negative prompt to explicitly exclude unwanted vehicle types.
* **B)** Increase the model's guidance scale to force a stricter interpretation of the prompt.
* **C)** Add specific, descriptive details about the subject, setting, and lighting.
* **D)** Introduce stylistic keywords like "photorealistic" to define the artistic tone.

**Correct Answer:** **C**

**Explainer:** The most effective way to improve the output is to enrich the prompt with specific details like "vintage red sports car," "driving on a coastal road," and "at sunset" to guide the model.

---

##### Question 3

A user is comparing two prompts. Prompt A is "a house." Prompt B is "A cozy, rustic log cabin in a pine forest during winter, smoke coming from the chimney, hyperrealistic." Why is Prompt B significantly more effective for generating a specific, high-quality image? Select the best answer.

* **A)** Prompt B provides specific details about the subject, setting, and desired style.
* **B)** Prompt A is often more effective because it gives the model creative freedom to produce a unique image.
* **C)** Prompt B uses more technical terms that the model's algorithm is designed to prioritize.
* **D)** Prompt B offers a narrative structure that helps the model compose a more coherent scene.

**Correct Answer:** **A**

**Explainer:** Prompt B is effective because it clearly defines the subject (log cabin), the setting (pine forest in winter), an action (smoke from chimney), and the desired artistic style (hyperrealistic).

---

##### Question 4

An artist is creating a series of images with a serene and peaceful mood for a meditation app. To guarantee the images do not contain any distracting or jarring elements, what is the most effective prompting strategy to explicitly prevent their appearance? Select the best answer.

* **A)** Increasing the emphasis on positive keywords like 'serene' and 'peaceful' in the main prompt
* **B)** Lowering the guidance scale to give the model more creative freedom to find a calm result
* **C)** Including terms like "– – no harsh lighting, — – no crowds, – – no conflict" to guide the mood
* **D)** Describing unwanted elements using negation within the main prompt, such as "a scene that does not have conflict"

**Correct Answer:** **C**

**Explainer:** A negative prompt is the specific tool designed to exclude unwanted objects, concepts, or moods, making sure the final result aligns with the desired serene feeling.

---

##### Question 5

A designer has created a portrait of a character but finds the composition too tightly cropped. They want to expand the image, adding more of the background scenery to the left and right of the character. Which generative AI technique allows a user to extend the canvas of an existing image? Select the best answer.

* **A)** Negative prompting
* **B)** Inpainting
* **C)** Outpainting
* **D)** Increasing the guidance scale

**Correct Answer:** **C**

**Explainer:** Outpainting, also known as "uncropping," is the technique used to extend an image beyond its original borders by generating new visual information that seamlessly matches the existing content.

---

##### Question 6

A tech company needs a website banner image. The brief requires: "An abstract, futuristic image representing data flowing through a network. It must use the company's color palette of blue, silver, and white, and have a clean, professional feel." Which prompt is most likely to succeed? Select the best answer.

* **A)** "Futuristic corporate banner, clean and professional design, using an abstract pattern of blue, silver, and white shapes"
* **B)** "Technical illustration of a computer network, data packets moving through fiber optic cables, binary code overlay"
* **C)** "Abstract visualization of a data network, flowing lines of light, futuristic, clean, professional, color palette of blue, silver, and white"
* **D)** "Abstract blue, silver, and white light trails on a dark background, creating a sense of digital motion and professionalism"

**Correct Answer:** **C**

**Explainer:** This prompt successfully translates the brief's abstract concept into concrete visual terms ("flowing lines of light") while including all the essential stylistic and color palette constraints.

---

##### Question 7

A marketing team needs to generate a series of five images for a social media campaign. The creative brief requires that all images feature different scenes but maintain a recognizable artistic style (e.g., "retro comic book art"). What is the best strategy to maintain this stylistic cohesion across all five images? Select the best answer.

* **A)** Use the initial successful image as a style guide for all subsequent image-to-image generations.
* **B)** Write five separate prompts but apply identical guidance scale and sampling step settings to all.
* **C)** Isolate and reuse the stylistic keywords in each prompt, along with a fixed seed number.
* **D)** Generate the first image and then use the outpainting feature to create the four other scenes.

**Correct Answer:** **C**

**Explainer:** Reusing the specific stylistic keywords (e.g., "retro comic book art") and a fixed seed are the most direct and reliable methods for maintaining a consistent artistic style across different generated scenes.

---

##### Question 8

A user's prompt is "a futuristic city." The generated images are technically good but look very generic, resembling common sci-fi tropes without a unique artistic vision. How can the prompt be improved to produce a more distinctive look? Select the best answer.

* **A)** Use a negative prompt to exclude common visual elements like 'flying cars' or 'neon signs'.
* **B)** Incorporate terms that define a unique visual aesthetic, such as 'brutalist architecture' or 'bioluminescent'.
* **C)** Detail the city's abstract cultural influences and non-visual technological advancements for context.
* **D)** Adjust the guidance scale downward to allow for more imaginative and varied artistic interpretations.

**Correct Answer:** **B**

**Explainer:** Specifying artistic movements or unique descriptive aesthetics is a powerful technique to guide the model away from generic outputs and toward a more specific and interesting vision.

---

##### Question 9

A user is trying to create a sign for a bakery that says "Fresh Bread Daily." They include this text in the prompt. What is a common limitation of many text-to-image models that they are likely to encounter? Select the best answer.

* **A)** The model may render each word in a completely different and inconsistent font style.
* **B)** The model might create the text and bakery items as separate, disconnected elements.
* **C)** The model may produce lettering that is misshapen, misspelled, or illegible.
* **D)** The model will focus on the sign's texture and style, ignoring the specific words.

**Correct Answer:** **C**

**Explainer:** While models are improving, many text-to-image generators struggle to render coherent and correctly spelled text, often producing distorted or meaningless characters.

---

##### Question 10

To create a highly detailed piece of concept art for a film, a designer plans their workflow. The scene is a futuristic marketplace on another planet. Which combination of techniques represents the most effective and comprehensive workflow? Select the best answer.

* **A)** Use a detailed prompt with stylistic keywords, apply negative prompts to exclude unwanted items, then use inpainting to refine specific details.
* **B)** Generate multiple variations from a detailed prompt, then manually combine the best elements in a separate photo editing program.
* **C)** Use a simple prompt to establish a basic layout, then iteratively use outpainting to expand the canvas and add layers of detail.
* **D)** Find a reference photograph of a marketplace and use an image-to-image process to transform it into the futuristic scene.

**Correct Answer:** **A**

**Explainer:** This multi-step process combines strong initial prompting with advanced techniques for refinement and editing, allowing for maximum control and detail in the final complex image.
