
## Week 50 · w/c 7 Dec 2026

### My Plan:
1. Main track — Software Architecture: Messaging & EDA
- [ ] Messaging Fundamentals	Synchronous vs asynchronous communication, messaging concepts
- [ ] Publish/Subscribe	Publishers, subscribers, topics, decoupling
- [ ] Message Queues	Producers, consumers, queue processing
- [ ] Event-Driven Architecture	Events, event producers, consumers, choreography
- [ ] Message Brokers Broker responsibilities, routing, exchanges, topics
- [ ] Delivery Guarantees At-most-once, at-east-once, exactly-once semantics
- [ ] Dead Letter Queues Handling failed messages and retries
- [ ] Practical Implementation 1: 01-pub-sub.js — Publish/Subscribe
- [ ] Practical Implementation 2: 02-messaging-queue.js — Message queue
- [ ] Practical Implementation 3: 03-event-driven-system.js — Event-driven system simulation

2. Side track — AI Engineering: OpenAI API
- [ ] OpenAI API	API fundamentals, authentication, requests
- [ ] Responses API	Understanding the Responses API
- [ ] Streaming	Streaming responses, deltas, completion events
- [ ] Function Calling	Defining functions and tools
- [ ] Tool Execution	Application-side tool execution and responses
- [ ] Error Handling	API failures, retries, validation
- [ ] Structured Outputs	Reliable structured responses using schemas
- [ ] Other - Node.js API calls, streaming responses, usage and first-token timing, zod schema validation, structured JSON outputs, function/tool call
- [ ] Practical Implementation: Calls the OpenAI Responses API, Streams the response, validates structured output, executes a function when requested, handles errors gracefully
- [ ] Zod - Basics, discriminatedUnion

3. Reading
- [ ] Book: Fundamentals of Software Architecture - Ch. 9	Architecture foundations
- [ ] Book: Fundamentals of Software Architecture - Ch. 10–11	Layered vs modular monolith
- [ ] Microsoft Azure Architecture Center: Asynchronous Messaging	Messaging fundamentals
    - [ ] Commands versus events.
    - [ ] Producers, consumers and message brokers.
    - [ ] Queue Based Messaging.
    - [ ] Message Persistence and Reliability.
    - [ ] Load balancing and load levelling.
    - [ ] Message Ordering.
    - [ ] Dead Letter Queue.
    - [ ] Azure Service Bus, Event Grid and Event Hubs.

- [ ] Microsoft Azure Architecture Center: Publisher-Subscriber	Pub/Sub design
    - [ ] Publishers and subscribers.
    - [ ] Topics and subscriptions.
    - [ ] Message brokers.
    - [ ] Fan-out communication.
    - [ ] Decoupling producers and consumers.
    - [ ] Advantages and limitations of Pub/Sub.
    - [ ] When to choose Service Bus, Event Grid or Event Hubs.
- [ ] Book: Fundamentals of Software Architecture - Ch. 15	Event-Driven Architecture: HIGHEST PRIORITY
- [ ] Microsoft Azure Architecture Center: Event-driven architecture style
    - [ ] Event producers, ingestion and consumers.
    - [ ] Pub/Sub versus event streaming.
    - [ ] Broker versus mediator topology.
    - [ ] Simple versus complex event processing.
    - [ ] Eventual consistency.
    - [ ] Event ordering and guaranteed delivery.
    - [ ] Error handling and observability.
    - [ ] Event schema evolution.
- [ ] Book: Fundamentals of Software Architecture - Ch. 18–19	Microservices and architecture selection
- [ ] Book: Fundamentals of Software Architecture - Ch. 14 (optional)	Service-based architecture

**Should be able to answer**
- [ ] When would you choose a message queue over Pub/Sub?
- [ ] What is the difference between a message, a command and an event?
- [ ] What responsibilities should a message broker handle?
- [ ] How do you handle failed messages, duplicate processing and event ordering?
- [ ] When would you choose Event Grid, Event Hubs or Service Bus in Azure?

4. Should update Obsidian vault:
**a. 00 Home & Navigation**
- [ ] Learning_Progress.md
- [ ] Learning_Roadmap.md
- [ ] Weekly_Learning_Log.md
- [ ] index.md (root dashboard)

**b. 01 Learning Paths**
- [ ] 01 Software Architecture/Architecture_Roadmap.md
- [ ] 02 AI Engineering/AI_Engineering_Roadmap.md

**c. 03 Software Architecture**
- [ ] 02 Messaging & Event Driven Architecture/Messaging Fundamentals.md
- [ ] Publish Subscribe.md
- [ ] Message Queues.md
- [ ] Event Driven Architecture.md
- [ ] Message Brokers.md
- [ ] Delivery Guarantees.md
- [ ] Dead Letter Queues.md
- [ ] DEvent Ordering.md
- [ ] 00 Architecture Fundamentals/Sync vs Async Communication.md

**d. 05 AI Engineering**
- [ ] 01 LLM Application Development/OpenAI API.md
- [ ] Responses API.md
- [ ] Streaming.md
- [ ] Function Calling.md
- [ ] Error Handling.md
- [ ] AI Application Architecture.md
- [ ] 03 AI Agents/Tool Calling.md

**e. Practical Implementations**
- [ ] 01-pub-sub.js
- [ ] 02-messaging-queue.js
- [ ] 03-event-driven-system.js





> [!abstract] This week's focus
> - **Main · Software Architecture (6 h):** complete Messaging & Event-Driven Architecture foundations. Build an end-to-end event-driven example in JavaScript and understand delivery guarantees, retries, idempotency, ordering and dead-letter queues.
> - **Side · AI Engineering (6 h):** consolidate the Responses API, streaming and structured outputs. Build a multi-tool calling workflow with application-side tool execution, validation and error handling.
> - **Reading (3 h):** messaging patterns in the Azure Architecture Center, the relevant OpenAI docs, and *Fundamentals of Software Architecture*.

### 🎯 Goals

- [ ] Build and explain a working event-driven JavaScript example.
- [ ] Explain how messaging systems handle failures, retries and duplicate messages.
- [ ] Build a working LLM tool-calling workflow.
- [ ] Update my notes with explanations, code examples and architectural trade-offs.

### 📚 Topics and notes

**Confidence:** ⚪ not started · 🔴 read only · 🟡 built or practised · 🟢 can explain without notes

#### Main · Messaging & Event-Driven Architecture

| Topic | My note or code | Source | Confidence |
| --- | --- | --- | --- |
| Synchronous vs asynchronous communication | [[03 Software Architecture/00 Architecture Fundamentals/Sync vs Async Communication\|Sync vs Async Communication]] | Study guide, session 1 | ⚪ |
| Messaging fundamentals | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Messaging Fundamentals\|Messaging Fundamentals]] | Study guide, session 1 | ⚪ |
| Publish/subscribe | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Publish Subscribe\|Publish Subscribe]] · `01-pub-sub.js` | Study guide, session 2 · Azure: Publisher-Subscriber | ⚪ |
| Message queues | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Message Queues\|Message Queues]] · `02-messaging-queue.js` | Study guide, session 3 | ⚪ |
| Message brokers | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Message Brokers\|Message Brokers]] | Azure: Asynchronous messaging options | ⚪ |
| Delivery guarantees and idempotency | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Delivery Guarantees\|Delivery Guarantees]] | Study guide, session 4 | ⚪ |
| Dead-letter queues and failure handling | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Dead Letter Queues\|Dead Letter Queues]] | Study guide, sessions 3–4 | ⚪ |
| Message ordering | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Event Ordering\|Event Ordering]] | Study guide, session 3 | ⚪ |
| Event-driven architecture | [[03 Software Architecture/02 Messaging & Event Driven Architecture/Event Driven Architecture\|Event Driven Architecture]] · `03-event-driven-system.js` | Study guide, session 5 · Azure: Event-driven architecture style | ⚪ |

Code lives in `03 Software Architecture/Implementations/Messaging/`.

#### Side · LLM application development

| Topic | My note | Source | Confidence |
| --- | --- | --- | --- |
| LLM API fundamentals and OpenAI API basics | [[05 AI Engineering/01 LLM Application Development/OpenAI API\|OpenAI API]] | OpenAI docs | ⚪ |
| Responses API | [[05 AI Engineering/01 LLM Application Development/Responses API\|Responses API]] | OpenAI: Responses API | ⚪ |
| Streaming responses | [[05 AI Engineering/01 LLM Application Development/Streaming\|Streaming]] | OpenAI: Streaming | ⚪ |
| Structured outputs and JSON Schema | [[05 AI Engineering/01 LLM Application Development/Structured Outputs\|Structured Outputs]] | OpenAI: Structured Outputs | ⚪ |
| Function calling | [[05 AI Engineering/01 LLM Application Development/Function Calling\|Function Calling]] | OpenAI: Function calling | ⚪ |
| Tool execution (application side) | [[05 AI Engineering/03 AI Agents/Tool Calling\|Tool Calling]] | OpenAI: Function calling | ⚪ |
| Error handling and retries | [[05 AI Engineering/01 LLM Application Development/Error Handling\|Error Handling]] | OpenAI docs | ⚪ |
| A complete tool-calling application | AI Agent learning project (`09 Projects & Implementations/00 Learning Projects/AI Agent`) | My own build | ⚪ |

Practical set-up: JavaScript / Node.js, through the organisation's AI gateway, with the key, gateway URL and model in a local `.env` file (never in these notes).

#### Reading

- *Fundamentals of Software Architecture*, 2nd edition (Richards & Ford): [O'Reilly](https://www.oreilly.com/library/view/fundamentals-of-software/9781098175504/)
- Azure: [Asynchronous messaging options](https://learn.microsoft.com/en-us/azure/architecture/guide/technology-choices/messaging) · [Publisher-Subscriber pattern](https://learn.microsoft.com/en-us/azure/architecture/patterns/publisher-subscriber) · [Event-driven architecture style](https://learn.microsoft.com/en-us/azure/architecture/guide/architecture-styles/event-driven)
- OpenAI: [Responses API](https://developers.openai.com/api/reference/responses/overview) · [Streaming responses](https://developers.openai.com/api/docs/guides/streaming-responses) · [Structured Outputs](https://developers.openai.com/api/docs/guides/structured-outputs)

### 🗓️ Daily plan

| Day | Software Architecture | AI Engineering |
| --- | --- | --- |
| Mon | Complete EDA concepts | Review the Responses API |
| Tue | Implement the event-driven system | Multi-tool calling |
| Wed | Retries, DLQ, idempotency | Tool execution and error handling |
| Thu | Message ordering and delivery guarantees | Structured output validation |
| Fri | Architecture trade-offs and diagrams | Build a complete LLM workflow |
| Weekend | Document and review | Document and review |

> [!example] Exercise that connects both tracks
> Use a realistic machine-vision scenario: *a camera detects a forklift in a restricted zone → an event is published → several consumers react (safety notification, image persistence, analytics, monitoring) → a separate LLM application turns operational events into a structured report.*
>
> Sketch the event flow, decide which consumers need queues, and define the report's JSON schema. Keep anything specific to my employer's real system in private notes.

### ⏱️ Sessions

| Date | Hours | Slot | What I did | Output |
| --- | --- | --- | --- | --- |
| Mon 7 Dec |  | Main |  |  |
| Mon 7 Dec |  | Side |  |  |

### ✅ Weekly review (Sunday)

**Total:** __ h (main __ · side __ · reading __) · target 15 h

**Done**
- [ ] 

**Carried over to next week**
- 

**One thing I can now explain:** 

**Blocker or open question:** 

**Revisit later** *(topics still at 🔴 or 🟡)*
- 

### 🔁 Vault updates

- [ ] Messaging & Event-Driven Architecture notes: concepts, examples, diagrams, trade-offs
- [ ] LLM Application Development notes: API experiments and reusable code
- [ ] [[00 Home & Navigation/Learning_Progress|Learning Progress]]: actual completion status
- [ ] [[01 Learning Paths/01 Software Architecture/Architecture_Roadmap|Architecture Roadmap]]: messaging and EDA progress
- [ ] [[01 Learning Paths/02 AI Engineering/AI_Engineering_Roadmap|AI Engineering Roadmap]]: Responses API and tool-calling progress
- [ ] Tick finished topics on the domain pages

### ➡️ Next week's focus

**Main:** finish the event-driven system (`03-event-driven-system.js`): producer, consumer and broker interaction; event notification vs event-carried state transfer; ordering, retries, duplicates and idempotency; dead-letter queues and failure handling.

**Side:** a reusable tool-calling workflow: multiple tool calls, API errors and retries, the difference between model-generated tool arguments and application-side execution, and a small end-to-end LLM application.


