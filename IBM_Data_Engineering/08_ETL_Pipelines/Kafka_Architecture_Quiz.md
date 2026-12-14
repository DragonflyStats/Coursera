# Apache Kafka Architecture and Stream Processing Quiz

This 10-question assessment evaluates foundational knowledge of Apache Kafka's distributed cluster architecture, the Kafka Streams API, Event Stream Processing (ESP) components, and command-line administration utilities.

---

## Summary Answer Key

* **Question 1:** A — Brokers
* **Question 2:** B — Computational graph
* **Question 3:** B — Receives, transforms, and forwards
* **Question 4:** D — Source and sink processor
* **Question 5:** D — Permanent persistency
* **Question 6:** B — Consumers
* **Question 7:** B — Storage
* **Question 8:** B — Event broker
* **Question 9:** D — Producers
* **Question 10:** A — `kafka-topics`

---

### Question 1

*A Kafka cluster consists of multiple distributed server nodes called brokers that manage storage, replication, and client read/write requests across topic partitions.*

**The Kafka server side is a cluster with many associated servers. What are the associated servers called?**

* **A.** **Brokers** *(Correct)*
* **B.** Controllers
* **C.** Associates
* **D.** Sub-servers

---

### Question 2

*The Kafka Streams API models stream processing applications as a computational graph—known as a stream processing topology—where data flows continuously through connected processing nodes.*

**Which of the following is Kafka Streams API based on?**

* **A.** Gantt chart
* **B.** **Computational graph** *(Correct)*
* **C.** Transformational graph
* **D.** Java

---

### Question 3

*Within a stream processing topology, each processor node continuously receives incoming records from upstream streams, applies transformation logic, and forwards the resulting records downstream.*

**Which of the following do stream processors do?**

* **A.** Processes and forwards
* **B.** **Receives, transforms, and forwards** *(Correct)*
* **C.** Extracts, loads, and transforms
* **D.** Extracts, transforms, and loads

---

### Question 4

*In a Kafka Streams topology, source processors act as entry points that ingest records from Kafka topics, while sink processors act as exit points that write processed records back to topics.*

**Kafka Streams API is based on a computational graph called a stream processing topology. And in the topology, each node is a stream processor, while edges are the I/O streams. In this topology we find two special types of processors: What are they called?**

* **A.** Stream and topic processor
* **B.** Mapping and transformation processor
* **C.** Aggregation and stream processor
* **D.** **Source and sink processor** *(Correct)*

---

### Question 5

*Unlike traditional message queues that delete messages immediately upon delivery, Kafka persists events durably on disk according to configurable retention policies, allowing consumers to read data at their own pace without a strict deadline.*

**Which of the following Kafka main features provides consumption without a deadline?**

* **A.** Distribution system
* **B.** Open source
* **C.** Reliability
* **D.** **Permanent persistency** *(Correct)*

---

### Question 6

*Consumers subscribe to one or more Kafka topics and pull stored event records from partitions in sequential order for downstream processing.*

**Once events are published and properly stored in topic partitions, you can create _________ to read them.**

* **A.** Producers
* **B.** **Consumers** *(Correct)*
* **C.** Brokers
* **D.** Partitions

---

### Question 7

*Within an Event Stream Processing (ESP) broker architecture, the storage sub-component handles persisting event logs to disk and encrypting data at rest.*

**The core component of any ESP is the event broker. Which event broker sub-component performs encryption on data?**

* **A.** Consumption
* **B.** **Storage** *(Correct)*
* **C.** Ingester
* **D.** Processor

---

### Question 8

*Serving as the central middleware layer in an Event Stream Processing system, the event broker receives incoming events from sources, buffers them, and makes them available for consumption by downstream destinations.*

**ESPs are a middle layer between multiple event sources and destinations. ESPs may have different architectures and components but also some common components. Which of the following common components receives and consumes events?**

* **A.** Analytic engine
* **B.** **Event broker** *(Correct)*
* **C.** Event storage
* **D.** Query engine

---

### Question 9

*Producers are client applications responsible for serializing, partitioning, and publishing event records into designated Kafka topics.*

**Which of the following Kafka core components publish events into topics?**

* **A.** Partitions
* **B.** Brokers
* **C.** Consumers
* **D.** **Producers** *(Correct)*

---

### Question 10

*The `kafka-topics` command-line script provides administrative commands to create, list, describe, alter, and delete topics within a Kafka cluster.*

**Which of the Kafka CLI script files manages topics?**

* **A.** **`kafka-topics`** *(Correct)*
* **B.** `kafka-console`
* **C.** `kafka-console-consumer`
* **D.** `kafka-console-producer`
