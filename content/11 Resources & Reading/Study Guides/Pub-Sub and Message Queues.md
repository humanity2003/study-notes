---
title: "Study Guide · Pub/Sub and Message Queues"
description: A hands-on path to learn publish/subscribe and message queues in JavaScript, then write my own notes.
tags:
  - study-guide
  - messaging
draft: true   # study guide: reference only, never published
---

> [!abstract] What this guide covers
> **Goal:** understand publish/subscribe and message queues well enough to build them, explain their trade-offs, and design asynchronous communication for an image-processing pipeline.
>
> **Time:** about 2 weeks as the main topic (~9 hours a week), in 6 sessions.
>
> **My notes this feeds** (in `03 Software Architecture/02 Messaging & Event Driven Architecture`):
> - **Messaging Fundamentals** · **Publish Subscribe** · **Message Queues** (main)
> - **Delivery Guarantees** · **Dead Letter Queues** (first draft)
>
> **Code:** my own files in `03 Software Architecture/Implementations/Messaging/`

## How to use this guide

For each session: **read the concepts → try the exercise myself first → compare with the reference solution → write my note → answer the check-yourself questions from memory.**

Reference solutions are folded away. Open one only after a real attempt, or when stuck for more than 20 minutes. All of them run with plain Node.js (v18+), no packages needed: `node 01-pub-sub.js`.

| Session | Topic | Type | Time | Code file |
| --- | --- | --- | --- | --- |
| 1 | Messaging fundamentals | Concepts + design exercise | 1.5 h | none |
| 2 | Publish/subscribe | Build | 3 h | `01-pub-sub.js` |
| 3 | Message queues | Build (weekend) | 4.5 h | `02-messaging-queue.js` |
| 4 | Delivery guarantees and duplicates | Build | 2 h | `04-duplicates-and-idempotency.js` |
| 5 | Pub/sub + queues together | Build (weekend) | 4 h | `03-event-driven-system.js` |
| 6 | Compare, decide, write | Notes + review | 3 h | none |

---

## Session 1 · Messaging fundamentals

### Concepts

**Why messaging?** With a direct (synchronous) call, the caller waits and both sides must be up at the same time. With messaging, the sender hands a message to a **broker** and carries on; the receiver processes it when it can. That gives:

- **Decoupling:** the sender doesn't need to know who receives, or whether they're up right now.
- **Load levelling:** bursts become a backlog that's worked through at a steady pace.
- **Resilience:** if a receiver is down, messages wait instead of being lost.

The price: things happen **later** (eventual consistency), failures surface **later**, and the flow is **harder to trace**.

**The vocabulary:**

| Term | Meaning |
| --- | --- |
| Message | A unit of data sent between components: an ID, a type, a payload and metadata |
| Producer / publisher | Sends messages |
| Consumer / subscriber | Receives and processes messages |
| Broker | The middleman that stores and routes messages (RabbitMQ, Azure Service Bus, Kafka…) |
| Queue | Point-to-point: **each message goes to one consumer** |
| Topic | Publish/subscribe: **each message goes to every subscriber** |

```mermaid
flowchart LR
  subgraph Queue [Queue: one consumer per message]
    P1[Producer] --> Q[(Queue)]
    Q --> W1[Worker A]
    Q --> W2[Worker B]
  end
  subgraph PubSub [Topic: every subscriber gets a copy]
    P2[Publisher] --> T{{Topic}}
    T --> S1[Subscriber 1]
    T --> S2[Subscriber 2]
  end
```

**Commands vs events.** Two kinds of message, and the difference matters:

| | Command | Event |
| --- | --- | --- |
| Meaning | "Please do X" | "X happened" |
| Example | `ValidateImage` | `ImageUploaded` |
| Name | Imperative | Past tense |
| Receivers | Exactly one handler | Zero, one or many |
| Usually sent via | A queue | A topic |

**Anatomy of a good message:**

```jsonc
{
  "id": "6f1c…",                 // unique: needed for de-duplication
  "type": "ImageUploaded",       // what this is
  "occurredAt": "2026-12-03T10:15:00Z",
  "correlationId": "batch-881",  // ties related messages together for tracing
  "data": { "imageId": "img-001", "site": "site-7", "blobPath": "raw/…/img-001.jpg" }
}
```

Note that the message carries a **reference** to the image (`blobPath`), not the image bytes.

### Design exercise (no code)

Take a simple image pipeline: *a camera uploads an image → it's validated → a thumbnail is made → metadata is stored → good images are sent for annotation.*

1. List every message that would flow through it.
2. Mark each as a **command** or an **event**.
3. Decide whether each travels over a **queue** or a **topic**, and why.

> [!example]- One possible answer
> | Message | Kind | Channel | Why |
> | --- | --- | --- | --- |
> | `ImageUploaded` | Event | Topic | Several services react (validation, thumbnails, audit) and the uploader shouldn't know them |
> | `ValidateImage` | Command | Queue | Exactly one validator should handle each image; several workers share the load |
> | `ImageAccepted` / `ImageRejected` | Event | Topic | Metadata, annotation and reporting may all care |
> | `SendToAnnotation` | Command | Queue | One owner, done once, may need retries |
>
> Many systems skip explicit commands and let each subscriber have its own queue on the topic. Session 5 builds exactly that.

### Write my note: Messaging Fundamentals

- In my own words: what problem does messaging solve that a direct API call doesn't?
- Queue vs topic, with one example of each from the pipeline above.
- Command vs event, and why the naming matters.
- What a good message contains, and why it carries a reference instead of the image.
- One downside of messaging I'd raise in a design review.

### Check yourself

> [!question]- What is temporal coupling, and how does a queue remove it?
> Temporal coupling means both sides must be running at the same time for an operation to succeed (typical of synchronous calls). A queue stores the message, so the producer succeeds even when the consumer is down; the consumer catches up later.

> [!question]- One message must reach a validation service, a thumbnail service and an audit log. Queue or topic?
> A topic: every subscriber needs its own copy. With a single queue, each message would go to only one of them.

> [!question]- Why does every message need a unique ID?
> Brokers may deliver the same message more than once. A unique ID lets consumers detect and ignore duplicates, and makes tracing possible.

---

## Session 2 · Publish/subscribe

### Concepts

In **pub/sub**, publishers send messages to a **topic**; every current **subscriber** to that topic receives a copy. Publishers and subscribers never reference each other: you can add a new subscriber without touching the publisher.

Key properties to understand by building:

- **Fan-out:** one publish, many deliveries.
- **Decoupling:** the publisher doesn't know who (if anyone) is listening.
- **Isolation:** a slow or failing subscriber must not affect the others, or the publisher.
- **Simple pub/sub doesn't store messages.** If nobody is subscribed when a message is published, it's gone. Brokers fix this with **durable subscriptions**: each subscription keeps its own queue (Session 5).

Real-world examples: Node's built-in `EventEmitter` (in-process), Redis Pub/Sub (fire-and-forget, no storage), Azure Event Grid, Service Bus topics, Kafka / Event Hubs (stored, replayable streams).

### Exercise 1: build a basic pub/sub broker

In `01-pub-sub.js`, write a `PubSub` class with:

- `subscribe(topic, handler)`: registers a handler; **returns a function that unsubscribes**.
- `publish(topic, message)`: calls every handler for that topic; returns how many subscribers it reached.

Test it: two subscribers to `image.uploaded`, publish one message, both receive it.

> [!hint]- Hint
> A `Map` from topic name to a `Set` of handler functions is enough. A `Set` makes unsubscribing a one-liner.

### Exercise 2: make it behave like a real broker

Extend your class so that:

1. **Delivery is asynchronous.** `publish` returns immediately and handlers run afterwards. (Try `setImmediate` or `queueMicrotask`.)
2. **Subscribers are isolated.** Add a subscriber that throws an error; the others must still receive the message, and the publisher must not crash.
3. **Unsubscribe works.** Unsubscribe one handler and publish again.
4. **Observe the loss.** Publish to a topic with no subscribers. What happens to the message?

Run it and note **the order of the console lines**. What does it tell you about who waits for whom?

> [!success]- Reference solution: `01-pub-sub.js`
> ```js
> // Exercise 1 + 2: an in-process pub/sub broker
> class PubSub {
>   constructor() {
>     this.topics = new Map(); // topic -> Set of handlers
>   }
>
>   subscribe(topic, handler) {
>     if (!this.topics.has(topic)) this.topics.set(topic, new Set());
>     this.topics.get(topic).add(handler);
>     return () => this.topics.get(topic)?.delete(handler); // unsubscribe
>   }
>
>   publish(topic, message) {
>     const handlers = [...(this.topics.get(topic) ?? [])];
>     for (const handler of handlers) {
>       // Deliver asynchronously and isolate failures: the publisher never waits,
>       // and one broken subscriber can't stop the others.
>       setImmediate(async () => {
>         try {
>           await handler(message);
>         } catch (err) {
>           console.error(`[${topic}] subscriber failed: ${err.message}`);
>         }
>       });
>     }
>     return handlers.length; // how many subscribers will receive it
>   }
> }
>
> // --- demo ---
> const bus = new PubSub();
>
> bus.subscribe("image.uploaded", (m) => console.log("thumbnail service  ->", m.imageId));
> bus.subscribe("image.uploaded", (m) => console.log("metadata service   ->", m.imageId));
> const stopAudit = bus.subscribe("image.uploaded", (m) => console.log("audit log          ->", m.imageId));
> bus.subscribe("image.uploaded", () => { throw new Error("I am broken"); });
>
> console.log("delivered to", bus.publish("image.uploaded", { imageId: "img-001" }), "subscribers");
> console.log("publisher carries on immediately");
>
> setTimeout(() => {
>   stopAudit();
>   console.log("--- after audit unsubscribed ---");
>   bus.publish("image.uploaded", { imageId: "img-002" });
>   console.log("no subscribers ->", bus.publish("model.trained", { modelId: "m-1" }), "(message is simply lost)");
> }, 50);
> ```

> [!example]- Expected output
> ```text
> delivered to 4 subscribers
> publisher carries on immediately
> thumbnail service  -> img-001
> metadata service   -> img-001
> audit log          -> img-001
> --- after audit unsubscribed ---
> no subscribers -> 0 (message is simply lost)
> thumbnail service  -> img-002
> metadata service   -> img-002
> ```

**What to notice:** "publisher carries on immediately" prints **before** any subscriber runs (asynchronous delivery). The broken subscriber is logged but doesn't stop the others. The `model.trained` message reaches nobody and is simply lost.

### Write my note: Publish Subscribe

- How pub/sub works, in my own words, with a diagram.
- My implementation: the key design decisions (async delivery, error isolation, unsubscribe) and **why** each matters.
- What surprised me when running it.
- The big limitation: no subscriber, no message. How real brokers solve it.
- Where pub/sub fits in an image pipeline.

### Check yourself

> [!question]- Why should a pub/sub broker deliver asynchronously and catch subscriber errors?
> So the publisher never waits for, or is broken by, its subscribers. A slow subscriber would otherwise slow every publish, and one exception would stop delivery to the rest.

> [!question]- A subscriber service restarts for two minutes. With simple pub/sub, what happens to events published during that time?
> They're lost for that subscriber: simple pub/sub only delivers to whoever is listening at that moment. Durable subscriptions (a queue per subscriber) keep them until it returns.

> [!question]- How do you add a new consumer of `image.uploaded` without changing the publisher?
> Subscribe the new service to the topic. The publisher doesn't reference subscribers, so nothing else changes. That's the decoupling pub/sub provides.

---

## Session 3 · Message queues (weekend build)

### Concepts

A **queue** holds messages until a consumer takes them; **each message is processed by exactly one consumer**. Several workers reading the same queue are **competing consumers**: add workers to go faster.

How a message's life works in most brokers (Azure Service Bus calls it *peek-lock*, SQS calls it *visibility timeout*):

```mermaid
sequenceDiagram
  participant Q as Queue
  participant W as Worker
  W->>Q: receive()
  Q-->>W: message (now invisible to other workers)
  alt success
    W->>Q: ack → deleted for good
  else failure
    W->>Q: nack → back in the queue (retry)
  else worker crashes, no answer
    Note over Q: visibility timeout expires<br/>→ message becomes visible again
  end
  Note over Q: after N failed attempts<br/>→ dead-letter queue
```

- **Ack (acknowledge):** "done, delete it".
- **Nack:** "failed, let someone retry".
- **Visibility timeout:** if a worker takes the message and goes silent, the queue assumes it died and makes the message available again.
- **Poison message:** a message that fails every time (corrupt file, bad data). Retrying forever would block or waste workers.
- **Dead-letter queue (DLQ):** where messages go after too many failed attempts, for a human or a tool to inspect.

Real-world examples: RabbitMQ queues, Azure Storage Queues, Azure Service Bus queues, Amazon SQS.

### Exercise 3: build a queue with workers, retries and a DLQ

In `02-messaging-queue.js`, write a `MessageQueue` class:

- `send(body)`: adds a message with a unique `id` and `attempts: 0`; returns the id.
- `receive()`: returns the next message (or `null`), increments `attempts`, and marks it **in flight** until a deadline (`visibilityTimeoutMs`).
- `ack(id)`: removes an in-flight message for good.
- `nack(id)`: puts it back for a retry, **or** moves it to `deadLetter` once `attempts` reaches `maxAttempts`.
- Messages whose visibility timeout has expired go back to the queue (or the DLQ) automatically.

Then simulate:

- 10 image jobs and **3 workers** sharing the queue.
- Each job takes 30–100 ms.
- 20% of attempts fail randomly (transient errors).
- One image always fails (a poison message).

Print which worker processed what, on which attempt, and what ended in the DLQ.

> [!hint]- Hints
> - `crypto.randomUUID()` gives unique IDs.
> - Keep three collections: `ready` (array), `inFlight` (Map of id → message + deadline), `deadLetter` (array).
> - Check for expired in-flight messages at the start of every `receive()`.
> - A worker is an `async` loop: receive, `await` some work, then ack or nack.

> [!success]- Reference solution: `02-messaging-queue.js`
> ```js
> // Exercise 3: a message queue with competing consumers, acks, retries and a DLQ
> const { randomUUID } = require("node:crypto");
> const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
>
> class MessageQueue {
>   constructor({ visibilityTimeoutMs = 500, maxAttempts = 3 } = {}) {
>     this.ready = [];            // messages waiting to be received
>     this.inFlight = new Map();  // id -> { message, invisibleUntil }
>     this.deadLetter = [];       // messages that failed too often
>     this.visibilityTimeoutMs = visibilityTimeoutMs;
>     this.maxAttempts = maxAttempts;
>   }
>
>   send(body) {
>     const message = { id: randomUUID(), body, attempts: 0 };
>     this.ready.push(message);
>     return message.id;
>   }
>
>   receive() {
>     this.#requeueExpired();
>     const message = this.ready.shift();
>     if (!message) return null;
>     message.attempts += 1;
>     this.inFlight.set(message.id, { message, invisibleUntil: Date.now() + this.visibilityTimeoutMs });
>     return message;
>   }
>
>   ack(id) {                      // processed successfully: delete for good
>     this.inFlight.delete(id);
>   }
>
>   nack(id) {                     // processing failed: retry or dead-letter
>     const entry = this.inFlight.get(id);
>     if (!entry) return;
>     this.inFlight.delete(id);
>     this.#retryOrDeadLetter(entry.message);
>   }
>
>   #requeueExpired() {            // worker vanished without ack/nack
>     const now = Date.now();
>     for (const [id, { message, invisibleUntil }] of this.inFlight) {
>       if (invisibleUntil <= now) {
>         this.inFlight.delete(id);
>         this.#retryOrDeadLetter(message);
>       }
>     }
>   }
>
>   #retryOrDeadLetter(message) {
>     if (message.attempts >= this.maxAttempts) this.deadLetter.push(message);
>     else this.ready.push(message);
>   }
>
>   stats() {
>     return { ready: this.ready.length, inFlight: this.inFlight.size, deadLetter: this.deadLetter.length };
>   }
> }
>
> module.exports = { MessageQueue };
>
> // --- demo: 3 competing workers, 10 jobs, some failures ---
> async function worker(name, queue, processed) {
>   while (true) {
>     const msg = queue.receive();
>     if (!msg) {
>       if (queue.stats().inFlight === 0 && queue.stats().ready === 0) return; // all done
>       await sleep(20);
>       continue;
>     }
>     try {
>       await sleep(30 + Math.random() * 70);                     // pretend to work
>       if (msg.body.imageId === "img-07") throw new Error("corrupt file"); // always fails
>       if (Math.random() < 0.2) throw new Error("transient error");        // sometimes fails
>       processed.push(`${msg.body.imageId} by ${name} (attempt ${msg.attempts})`);
>       queue.ack(msg.id);
>     } catch (err) {
>       console.log(`${name}: ${msg.body.imageId} failed (${err.message}), attempt ${msg.attempts}`);
>       queue.nack(msg.id);
>     }
>   }
> }
>
> if (require.main === module) (async () => {
>   const queue = new MessageQueue({ maxAttempts: 3 });
>   for (let i = 1; i <= 10; i++) queue.send({ imageId: `img-${String(i).padStart(2, "0")}` });
>
>   const processed = [];
>   await Promise.all(["worker-A", "worker-B", "worker-C"].map((n) => worker(n, queue, processed)));
>
>   console.log("\nprocessed:", processed.length);
>   processed.forEach((p) => console.log("  " + p));
>   console.log("dead-lettered:", queue.deadLetter.map((m) => `${m.body.imageId} after ${m.attempts} attempts`));
> })();
> ```

> [!example]- Example output (varies each run because of the random failures)
> ```text
> worker-A: img-01 failed (transient error), attempt 1
> worker-C: img-03 failed (transient error), attempt 1
> worker-C: img-06 failed (transient error), attempt 1
> worker-A: img-07 failed (corrupt file), attempt 1
> worker-C: img-09 failed (transient error), attempt 1
> worker-C: img-07 failed (corrupt file), attempt 2
> worker-C: img-07 failed (corrupt file), attempt 3
>
> processed: 9
>   img-02 by worker-B (attempt 1)
>   img-04 by worker-A (attempt 1)
>   img-05 by worker-B (attempt 1)
>   img-08 by worker-B (attempt 1)
>   img-10 by worker-A (attempt 1)
>   img-01 by worker-C (attempt 2)
>   img-03 by worker-B (attempt 2)
>   img-06 by worker-A (attempt 2)
>   img-09 by worker-B (attempt 2)
> dead-lettered: [ 'img-07 after 3 attempts' ]
> ```

### Experiments to try

Change one thing at a time and note what happens:

1. **1 worker vs 5 workers.** How does total time change? Is the order of processing still the original order?
2. **`maxAttempts: 1`.** What ends up in the DLQ now?
3. **Visibility timeout shorter than the processing time** (e.g. `visibilityTimeoutMs: 20`). What goes wrong? *(This leads straight into Session 4.)*

### Write my note: Message Queues

- How a queue differs from pub/sub, in one paragraph.
- Competing consumers: why adding workers increases throughput, and what it does to ordering.
- The message lifecycle: receive → ack / nack / timeout → DLQ, with my own diagram.
- Results of my three experiments.
- Where queues fit in an image pipeline (e.g. validation work).

### Check yourself

> [!question]- Why does a message become invisible while a worker processes it?
> So other workers don't process the same message at the same time. If the worker never acknowledges it (for example it crashed), the message becomes visible again after the timeout and someone else retries it.

> [!question]- What is a poison message, and why does it need a dead-letter queue?
> A message that fails on every attempt, such as a corrupt file. Without a limit it would be retried forever, wasting workers and possibly blocking others. The DLQ removes it from the flow and keeps it for investigation.

> [!question]- Five workers read one queue. Will messages be processed in the order they were sent?
> Not reliably. Workers start in order but finish at different times, and retries go back into the queue. Strict ordering needs a single consumer or per-key ordering (e.g. sessions in Service Bus), which reduces parallelism.

> [!question]- Who should watch the dead-letter queue?
> Someone must own it, with an alert when it's not empty. An unwatched DLQ is where data quietly disappears.

---

## Session 4 · Delivery guarantees and duplicates

### Concepts

| Guarantee | Meaning | When you get it |
| --- | --- | --- |
| **At-most-once** | Never duplicated, may be lost | Ack *before* processing, or fire-and-forget pub/sub |
| **At-least-once** | Never lost, may be duplicated | Ack *after* processing. **The usual default** |
| **Exactly-once** | Neither | Only inside specific systems. End to end, you build it as **at-least-once + idempotency** |

**Why duplicates happen:** a worker does the work, then crashes (or the network drops) *before* the ack reaches the broker. The broker can't tell "never processed" from "processed but the ack was lost", so it delivers again.

**Idempotency** means processing the same message twice has the same effect as once. Common ways:

- **Check before acting:** remember processed message IDs or business keys and skip repeats.
- **Upsert with a natural key:** e.g. use `imageId` as the database record's `_id`, so a second write updates instead of duplicating.
- **Conditional updates:** "set status to `done` **only if** it is `processing`".

### Exercise 4: create a duplicate, then fix it

In a new file `04-duplicates-and-idempotency.js`, reuse your `MessageQueue` (export it from `02-messaging-queue.js` with `module.exports = { MessageQueue }`):

1. Send one message for `img-42`.
2. The worker writes a record to a pretend database (an array), then **"crashes" before acking**: just don't ack the first time.
3. Wait for the visibility timeout. The message is redelivered and the worker writes again. **Count the records.**
4. Now make the worker idempotent, using `imageId` as the key, and run it again.

> [!success]- Reference solution: `04-duplicates-and-idempotency.js`
> ```js
> // Exercise 4: at-least-once delivery creates duplicates; idempotency makes them harmless
> const { MessageQueue } = require("./02-messaging-queue");
> const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
>
> async function run({ idempotent }) {
>   const queue = new MessageQueue({ visibilityTimeoutMs: 100, maxAttempts: 5 });
>   const database = [];            // pretend metadata store
>   const processedIds = new Set(); // what an idempotent consumer remembers
>
>   queue.send({ imageId: "img-42", site: "site-7" });
>
>   let crashedOnce = false;
>   for (let tick = 0; tick < 20; tick++) {
>     const msg = queue.receive();
>     if (msg) {
>       const key = msg.body.imageId; // business key: same image => same record
>       if (idempotent && processedIds.has(key)) {
>         console.log(`  attempt ${msg.attempts}: already processed ${key}, just ack`);
>         queue.ack(msg.id);
>         continue;
>       }
>       database.push({ ...msg.body });  // the side effect
>       processedIds.add(key);
>       if (!crashedOnce) {
>         crashedOnce = true;
>         console.log(`  attempt ${msg.attempts}: wrote record, then CRASHED before ack`);
>         continue;                        // no ack, no nack: the message times out
>       }
>       console.log(`  attempt ${msg.attempts}: wrote record and acked`);
>       queue.ack(msg.id);
>     }
>     await sleep(25);
>   }
>   console.log(`  records in database: ${database.length}\n`);
> }
>
> (async () => {
>   console.log("Without idempotency:");
>   await run({ idempotent: false });
>   console.log("With idempotency:");
>   await run({ idempotent: true });
> })();
> ```

> [!example]- Expected output
> ```text
> Without idempotency:
>   attempt 1: wrote record, then CRASHED before ack
>   attempt 2: wrote record and acked
>   records in database: 2
>
> With idempotency:
>   attempt 1: wrote record, then CRASHED before ack
>   attempt 2: already processed img-42, just ack
>   records in database: 1
> ```

> [!warning] The in-memory `Set` is only for the exercise
> A real worker restarts and loses its memory. In production, idempotency lives in the **database**: a unique key, an upsert, or a conditional update.

To run the files from Sessions 4 and 5 directly, wrap the demo at the bottom of `02-messaging-queue.js` in `if (require.main === module) { … }`. Then requiring the file only loads the class, without running its demo.

### Write my notes: Delivery Guarantees (first draft) and Dead Letter Queues (first draft)

- The three guarantees in my own words, with the "ack before vs ack after" explanation.
- My duplicate experiment: what happened and how I fixed it.
- Idempotency techniques, and which I'd use for storing image metadata.
- DLQs: when messages go there, and what a team should do about them.

### Check yourself

> [!question]- Why is "exactly-once delivery" not really achievable end to end?
> A consumer can't tell whether a redelivered message was already processed (with the ack lost) or never processed. So systems deliver at least once and make processing idempotent: effectively-once.

> [!question]- Ack before processing or after? What does each give you?
> Before: at-most-once (a crash loses the message). After: at-least-once (a crash causes a redelivery, so possibly a duplicate). For data you can't lose, ack after and make the consumer idempotent.

> [!question]- How would you make "store metadata for an uploaded image" idempotent?
> Use a stable key, such as the image ID or a hash of its content, as the record's ID and upsert, so a repeat writes the same single record.

---

## Session 5 · Pub/sub and queues together (weekend build)

### Concepts

Real brokers combine both patterns: a **topic** fans each event out to **one queue per subscription**. Each subscriber gets its own durable copy, its own workers, its own retries and its own DLQ. That's how Azure Service Bus topics/subscriptions, RabbitMQ fanout exchanges and Amazon SNS → SQS work.

```mermaid
flowchart LR
  CAM[Camera] -->|ImageUploaded| T{{Topic: image.uploaded}}
  T --> VQ[(Queue: validation)]
  T --> TQ[(Queue: thumbnails)]
  VQ --> V1[Validator 1]
  VQ --> V2[Validator 2]
  TQ --> TH[Thumbnailer]
  V1 & V2 -->|ImageValidated| T2{{Topic: image.validated}}
  T2 --> IQ[(Queue: indexer)]
  IQ --> IX[Metadata indexer]
  VQ -. after 3 failures .-> DLQ[(Validation DLQ)]
```

### Exercise 5: a mini event-driven image pipeline

In `03-event-driven-system.js`:

1. Write a `Topic` class whose `subscribe(name)` creates and returns a `MessageQueue`, and whose `publish(event)` sends a copy to every subscription queue.
2. Build the pipeline in the diagram: `image.uploaded` → validation (2 workers) and thumbnails (1 worker); validation publishes `image.validated` → indexer.
3. Validation rules: width under 640 → `rejected`; a 0-byte file throws an error (permanent failure → DLQ).
4. Upload 4 images, including one tiny and one empty, and print what happens.

> [!success]- Reference solution: `03-event-driven-system.js`
> ```js
> // Exercise 5: pub/sub + queues together, a tiny image-processing pipeline
> // A topic fans each event out to one queue per subscription (like Service Bus
> // topics/subscriptions or a RabbitMQ fanout exchange). Each queue has its own
> // workers, retries and dead-letter queue, so subscribers are fully independent.
> const { MessageQueue } = require("./02-messaging-queue");
> const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
>
> class Topic {
>   constructor(name) { this.name = name; this.subscriptions = new Map(); }
>   subscribe(subName, options) {
>     const queue = new MessageQueue(options);
>     this.subscriptions.set(subName, queue);
>     return queue;
>   }
>   publish(event) {
>     for (const queue of this.subscriptions.values()) queue.send(event); // durable copy per subscriber
>   }
> }
>
> function startWorker(name, queue, handle, stop) {
>   return (async () => {
>     while (!stop.done) {
>       const msg = queue.receive();
>       if (!msg) { await sleep(10); continue; }
>       try { await handle(msg.body); queue.ack(msg.id); }
>       catch (err) { console.log(`  ${name}: ${msg.body.imageId} failed (${err.message}), attempt ${msg.attempts}`); queue.nack(msg.id); }
>     }
>   })();
> }
>
> (async () => {
>   const imageUploaded = new Topic("image.uploaded");
>   const imageValidated = new Topic("image.validated");
>
>   const validationQ = imageUploaded.subscribe("validation", { maxAttempts: 3 });
>   const thumbnailQ = imageUploaded.subscribe("thumbnails", { maxAttempts: 3 });
>   const indexerQ = imageValidated.subscribe("metadata-indexer", { maxAttempts: 3 });
>
>   const stop = { done: false };
>   const workers = [
>     startWorker("validator-1", validationQ, validate, stop),
>     startWorker("validator-2", validationQ, validate, stop),
>     startWorker("thumbnailer", thumbnailQ, async (e) => { await sleep(40); console.log(`  thumbnail made for ${e.imageId}`); }, stop),
>     startWorker("indexer", indexerQ, async (e) => console.log(`  indexed ${e.imageId}: ${e.status}`), stop),
>   ];
>
>   async function validate(e) {
>     await sleep(20 + Math.random() * 40);
>     if (e.sizeBytes === 0) throw new Error("empty file");          // permanent failure -> DLQ
>     imageValidated.publish({ imageId: e.imageId, status: e.width >= 640 ? "accepted" : "rejected: too small" });
>   }
>
>   console.log("Camera uploads 4 images:");
>   imageUploaded.publish({ imageId: "img-1", width: 1920, sizeBytes: 3_000_000 });
>   imageUploaded.publish({ imageId: "img-2", width: 320, sizeBytes: 90_000 });
>   imageUploaded.publish({ imageId: "img-3", width: 1280, sizeBytes: 0 });
>   imageUploaded.publish({ imageId: "img-4", width: 1920, sizeBytes: 2_500_000 });
>
>   await sleep(800);
>   stop.done = true;
>   await Promise.all(workers);
>   console.log("\nvalidation DLQ:", validationQ.deadLetter.map((m) => m.body.imageId));
>   console.log("queue stats:", { validation: validationQ.stats(), thumbnails: thumbnailQ.stats(), indexer: indexerQ.stats() });
> })();
> ```

> [!example]- Example output
> ```text
> Camera uploads 4 images:
>   indexed img-1: accepted
>   indexed img-2: rejected: too small
>   thumbnail made for img-1
>   indexed img-4: accepted
>   validator-1: img-3 failed (empty file), attempt 1
>   thumbnail made for img-2
>   validator-1: img-3 failed (empty file), attempt 2
>   thumbnail made for img-3
>   validator-1: img-3 failed (empty file), attempt 3
>   thumbnail made for img-4
>
> validation DLQ: [ 'img-3' ]
> queue stats: {
>   validation: { ready: 0, inFlight: 0, deadLetter: 1 },
>   thumbnails: { ready: 0, inFlight: 0, deadLetter: 0 },
>   indexer: { ready: 0, inFlight: 0, deadLetter: 0 }
> }
> ```

### Discussion questions (put the answers in my note)

1. **img-3 got a thumbnail even though validation failed.** Is that a bug? What are two ways to change it, and what does each cost?
2. **Add an audit subscriber** to `image.uploaded`. How many lines changed in the publisher?
3. **The thumbnail service is down for an hour.** What happens to validation and indexing? What happens to the thumbnails when it comes back?
4. **Where would you put the correlation ID**, and how would you trace one image through all three queues?

> [!example]- Thoughts on question 1
> Subscribers are independent by design, so this is expected, not a bug. Options: (a) make thumbnails subscribe to `image.validated` (accepted only) instead of `image.uploaded`, which is simpler but delays thumbnails until validation finishes; or (b) keep it parallel and clean up thumbnails for rejected images, which is faster but adds work and a temporary inconsistency. Choosing between them is a trade-off worth an ADR.

---

## Session 6 · Compare, decide, write

### Pub/sub vs message queue

Fill this table in my own words first, then compare:

> [!example]- Reference comparison
> | | Message queue | Pub/sub topic |
> | --- | --- | --- |
> | Delivery | Each message to **one** consumer | Each message to **every** subscriber |
> | Purpose | Share work; level load | Broadcast that something happened |
> | Typical message | Command: `ValidateImage` | Event: `ImageUploaded` |
> | Scaling | Add competing consumers | Add subscribers (and workers per subscription) |
> | Storage | Holds messages until processed | Simple pub/sub: none. Durable subscriptions: a queue each |
> | Coupling | Producer knows there's a job to do | Publisher knows nothing about subscribers |
> | Failure handling | Retries, visibility timeout, DLQ | Per subscription, if durable |

### A decision guide

```mermaid
flowchart TD
  A{Should more than one<br/>service react?} -->|Yes| B{Must every subscriber<br/>get it even if down<br/>for a while?}
  A -->|No, one owner does the work| Q[Queue +<br/>competing consumers]
  B -->|Yes| D[Topic with durable<br/>subscriptions<br/>= queue per subscriber]
  B -->|No, live updates only| P[Simple pub/sub<br/>e.g. dashboards]
```

### Final review

1. Re-read my five notes. Can each one stand alone for someone who hasn't seen this guide?
2. Answer all the check-yourself questions **without looking**. Note the ones I missed and revisit those sections.
3. Tick the matching items on my Software Architecture page, and publish the notes (remove `draft: true`) once they're mine.

### Stretch (optional, later)

- **A real broker:** run RabbitMQ in Docker (January's topic) and port Exercise 5 to it with the `amqplib` package, or use an Azure Service Bus namespace if a sandbox subscription is available.
- **Explore the Azure services:** read when to use Event Grid, Service Bus and Event Hubs: [Azure messaging services compared](https://learn.microsoft.com/en-us/azure/service-bus-messaging/compare-messaging-services).
- **Read:** [Competing Consumers pattern](https://learn.microsoft.com/en-us/azure/architecture/patterns/competing-consumers) · [Publisher-Subscriber pattern](https://learn.microsoft.com/en-us/azure/architecture/patterns/publisher-subscriber) · [Queue-Based Load Leveling](https://learn.microsoft.com/en-us/azure/architecture/patterns/queue-based-load-leveling)
- **Book:** *Designing Data-Intensive Applications*, chapter 11 (Stream Processing), first half on messaging systems.
