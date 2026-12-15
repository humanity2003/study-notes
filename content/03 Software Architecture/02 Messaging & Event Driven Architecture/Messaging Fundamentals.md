## Messaging Fundamentals: ##
Messaging is how parts of a system talk to each other by passing messages, instead of calling each otehr directly and waiting for a reply. It matters a lot in Machine Vision, because a vision line has many components with run with different speeds and fail on their own: cameras, inference, PLCs, MES and dashboards.

### Why messaging at all? ###
A direct call(gRPC or REST) is synchronous in nature. The caller waits and if the service is slow or down, the caller is stuck too. Messaging puts a btoker in the middle and that gives three kinds of decoupling:

- **Time:** The producer and subscriber do not need to be running at the same moment. The broker holds the message till someone takes it.
- **Space:** The producer does not know who consumes the message or how many consumers are there. It knows only the queue or topic name.
- **Load:** a burst of message builds up in the queue and does not flood the consumer. This is called buffering or load levelling.

The cost is now you have a distributed system. Delivery becomes uncertain, ordering gets harder, and debugging gets harder. Most of messaging fundamentals is managing the cost.


|        | Point-to-point queue | Publish/subscribe topic | 
| -------- | -------- | -------- |
| Who receives a message    | Exactly one consumer     | Every subscriber gets a copy |
| What the messages are | Work to be done | Facts that something happened |
| Vision-line example | Camera node → queue → competing inference workers 1 and 2| Vision result → topic → inspection log, dashboard, reject actuator |
| Main benefit | Horizontal scaling: add a GPU worker, throughput goes up| Add a new consumer later without touching the producer |

A related discussion is **commands vs events**. A command(inspects this frame) goes to one handler that owns the action. An event (part 4711 failed) announces something has already happened and the producer does not care who reacts. Mixing the two is a common design mistake.

### Delivery Guarantees ###

This is the most important idea to understand well. Every messaging system gives one of the two guarantees. 

| Guarantee | What it means | Typical cost |
| -------- | -------- | -------- |
| At-most-once | Sent once, may be lost | Fastest, no retries |
| At-least-once | Retried until acknowledged, so may arrive twice | The practical default |
| Exactly-once | Each effect happens once | Only within limits, need co-operation from the consumers |

In reality you design for *at-least-once delivery plus idempotent consumers.* An idempotent consumer can handle the same message twice without any harm, usually by keyeing a message ID or part ID. True exactly-once delivery across systems mostly isn't possible. What platforms sell as "Exactly-once" is usually at-least-once delivery with deduplication or transactions within one system. 
Acknowledgement makes this work. A consiumer acks a message only after it is finished with processing it. If the consumer crashes before acking, the broker delivers the message again.

### Ordering ###
Global ordering is expensive, and you rarely need it. Most systems guarantee ordering per partition or per key. For example, all messages for camera 3, or for part 4711, stay in order relative to each other, but there's no ordering across keys. Choosing the partition key is a real architecture decision, because it sets both your ordering guarantees and your maximum parallelism.
For a Vision pipeline:
Flet UI → KEDA Queues → Azure Functions → Kubeflow → v7 → MongoDB / Azure Blob.

Imagine the camera pipeline generates these events:
CAM-001 → Image uploaded
CAM-002 → Image uploaded
CAM-001 → Annotation requested
CAM-003 → Image uploaded
CAM-001 → Annotation completed
CAM-002 → Annotation requested
If you partition by camera ID:
- CAM-001 processing maintains its relative sequence.
- CAM-002 processing maintains its relative sequence.
- CAM-003 processing maintains its relative sequence.
- Different cameras can be processed concurrently.

### When things go wrong ###
- **Retries with backoff:** wait longer between each retry, so you don't hammer a dependency that's already failing.
- **Dead-letter queue (DLQ):** after N failed attempts, a "poison" message is moved aside so it stops blocking the queue. Someone then has to monitor the DLQ.
- **Backpressure:** what happens when consumers can't keep up? The queue grows, memory fills, and latency climbs. Decide up front whether to drop frames, sample them, slow the producer, or scale out. On a vision line, a stale inspection result can be worse than none at all.
- **TTL / expiry:** a reject decision that arrives after the part has passed the actuator is useless, so let such messages expire.