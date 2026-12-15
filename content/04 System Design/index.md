---
title: "04 · System Design"
description: Requirements and estimation, scalability and performance, distributed data, messaging, reliability and observability.
aliases:
  - System Design Hub
  - System Design Learning
tags:
  - domain
  - system-design
---

> [!abstract] Why this domain matters
> System design is architecture under **load and failure**: what happens with ten times more images, when a node dies, or when a message arrives twice. It's the language of design reviews with senior engineers, and of technical interviews for leadership roles.
>
> My objective is to reason about a system as a whole: estimate its load, choose how it scales, decide where data lives and how consistent it must be, plan for failure, and know how to see what it's doing in production.
>
> This domain builds on [[02 Engineering Foundations/index|Engineering Foundations]] and [[03 Software Architecture/index|Software Architecture]], and applies them to the scale and reliability demands of machine vision and AI platforms.

## 🎯 Learning objectives

By developing these capabilities, I should be able to:

- Turn a problem statement into functional and non-functional requirements.
- Estimate request rates, storage growth and bandwidth with back-of-envelope maths.
- Choose between vertical and horizontal scaling, and explain load balancing.
- Apply caching strategies and handle cache invalidation.
- Explain replication, partitioning and sharding, and the trade-offs of each.
- Explain the CAP theorem and choose consistency levels per piece of data.
- Design systems with queues and pub/sub for buffering and decoupling.
- Make operations safe to retry with timeouts, retries and idempotency.
- Protect services with rate limiting and plan for high availability.
- Design observability with metrics, logs, traces and meaningful alerts.

## Subdomains

| # | Subdomain | Focus | When |
| --- | --- | --- | --- |
| 00 | Requirement & Estimation | Functional vs non-functional requirements, capacity estimates | Dec 2026 – Feb 2027 |
| 01 | Scalability & Performance | Scaling, load balancing, caching | Dec 2026 – Feb 2027 |
| 02 | Distributed Data | Replication, partitioning, consistency, blob storage | Dec 2026 – Feb 2027 |
| 03 | Messaging & Communication | Queues and pub/sub at system level | **Dec 2026 (now)**, with 03 Messaging |
| 04 | Reliability & Resilience | Idempotency, retries, timeouts, rate limiting, high availability | Dec 2026 – Feb 2027 |
| 05 | Observability | Metrics, logs, traces, alerting | Dec 2026 – Feb 2027 |

> [!tip] How I study this domain
> System design is my **side topic** for the first quarter: about 4 hours a week alongside the main hands-on topic. Messaging & Communication goes first because it pairs with the current messaging implementations in Software Architecture.

---

## Learning path

### 00 · Requirement & Estimation

Understand what a system must do and how much load it must handle before choosing any design.

- [ ] Functional requirements
- [ ] Non-functional requirements
- [ ] System constraints and assumptions
- [ ] Back-of-envelope Capacity estimation
- [ ] Traffic and throughput estimation
- [ ] Storage estimation
- [ ] Availability and performance targets

**Expected outcome:** write measurable requirements (latency, throughput, availability, durability) and estimate load, storage and bandwidth to the right order of magnitude.

### 01 · Scalability & Performance

Understand how systems handle growing load and stay fast.

- [ ] Vertical vs horizontal scaling *(planned)*
- [ ] Load balancing and API gateways *(planned)*
- [ ] Caching strategies and invalidation *(planned)*
- [ ] Database performance and optimisation
- [ ] Throughput and latency
- [ ] Bottleneck identification
- [ ] Backpressure and workload management

**Expected outcome:** Identify scaling constraints, evaluate performance bottlenecks and choose appropriate strategies to handle increasing workloads.

### 02 · Distributed Data

Understand how data is copied, split and kept consistent across machines.

- [ ] Replication, partitioning and sharding *(planned)*
- [ ] CAP theorem and consistency models *(planned)*
- [ ] Eventual consistency
- [ ] Database Selection and trade-offs
- [ ] Data ownership and access patterns
- [ ] Distributed transactions
- [ ] Blob storage patterns for large files *(planned)*

**Expected outcome:** choose replication and partitioning strategies, decide the consistency each piece of data needs, and design storage for large images and 3D data.

### 03 · Messaging & Communication

Understand queues and pub/sub as building blocks for whole systems.

- [ ] Synchronous vs asynchronous communication
- [ ] Request-response communication
- [ ] Message queues
- [ ] Publish/Subscribe
- [ ] Event streaming
- [ ] Communication failure handling
- [ ] Backpressure and message processing

**Expected outcome:** use queues to absorb bursts and decouple components, and explain delivery guarantees, dead-letter queues and their effect on consistency.

### 04 · Reliability & Resilience

Understand how systems keep working correctly when parts of them fail.

- [ ] Idempotency, retries and timeouts *(planned)*
- [ ] Rate limiting *(planned)*
- [ ] High availability *(planned)*
- [ ] Availability and reliability
- [ ] Redundancy and failover
- [ ] Fault tolerance
- [ ] Circuit breakers
- [ ] Bulkheads
- [ ] Graceful degradation
- [ ] Disaster recovery and backup strategies
- [ ] Recovery objectives: RTO and RPO

**Expected outcome:** make operations safe to retry, prevent retry storms and overload, and design for failover with clear availability targets.

### 05 · Observability

Understand how to see what a running system is doing, and why.

- [ ] Logging
- [ ] Metrics
- [ ] Distributed tracing
- [ ] onitoring and alerting
- [ ] Service-level indicators and objectives
- [ ] Pipeline observability
- [ ] Performance and error monitoring

**Expected outcome:** choose the right signals (metrics, logs, traces), trace a request across services and queues, and design alerts that people act on.

---

## 🧭 A design conversation, in order

```mermaid
flowchart LR
  R[Requirements] --> E[Estimate load<br/>& storage]
  E --> H[High-level design]
  H --> D[Deep dives:<br/>data, scaling, async]
  D --> F[Failure modes:<br/>retries, idempotency,<br/>limits]
  F --> O[Observability<br/>& cost]
```

I use this order in design reviews and interview practice. Most weak designs skip the first two steps.

## 🛠️ Practical application

System design is learned by designing, estimating and testing, not just reading.

| Exercise | System design concepts |
| --- | --- |
| Write requirements for an image-ingestion service | Functional vs non-functional requirements, SLOs |
| Estimate camera image-processing capacity | Throughput, storage and resource estimation | 
| Design a scalable image-processing pipeline | Horizontal scaling, workers and queues| 
| Design a caching strategy for device configuration | Caching, consistency and performance| 
| Design a resilient message-processing workflow | Retries, failure handling and recovery | 
| Design distributed image and metadata storage | Data modelling, storage and access patterns | 
| Define monitoring for an AI processing pipeline | Metrics, logs, traces and alerting | 
| Compare two alternative platform designs | Trade-offs, constraints and architectural decisions | 

## 🏭 Connection to industrial engineering

Machine-vision platforms are a strong system-design case study: bursty uploads, very large files, long-running jobs and strict data integrity. Questions to investigate:

- How many cameras can a platform support with the available infrastructure?
- How much image data will be generated daily, weekly and monthly?
- What processing capacity is required to handle incoming images?
- How should large images and 3D point clouds be stored, tiered and retained?
- What happens when a processing worker crashes halfway through a batch?
- How can image-processing steps be retried without creating duplicate records?
- How should external APIs (annotation tools, LLM providers) be rate-limited and retried?
- How do you trace one image from upload to trained model?
- How should processing workloads scale when multiple cameras generate events simultaneously?
- What happens when a processing worker or cloud service becomes unavailable?
- How should the platform behave during network interruptions?
- How can latency be measured from image capture to processing result?
- How should image data, annotations and processing metadata be stored?
- How can the system be monitored and troubleshot across edge devices, cloud services and AI pipelines?

The objective is to apply these principles to realistic industrial constraints, without exposing any employer's confidential architecture or figures.

## 🔍 Application to my engineering role

I will use my current Machine Vision and AI platform environment to practise system-level design.

Areas to investigate include:
- Device workload: Number of cameras, image frequency, image dimensions and data volume.
- Backend capacity: API throughput, concurrent requests and processing coordination.
- Data storage: MongoDB capacity, Azure Blob Storage and retention requirements.
- Pipeline scaling: Azure Functions, Kubernetes, Kubeflow and KEDA.
- Messaging: Queue depth, processing throughput, retry behaviour and backlog management.
- Performance: End-to-end processing latency and resource utilisation.
- Reliability: Service failures, device connectivity, recovery and operational continuity.
- Observability: Logs, metrics, alerts and pipeline health.

The goal is to move from understanding individual components to evaluating the behaviour and limitations of the complete platform.

## 🔗 Related engineering domains

| Domain | Relationship |
| --- | --- |
| [[02 Engineering Foundations/index\|Engineering Foundations]] | Provides networking, databases, distributed communication and the code to build experiments |
| [[03 Software Architecture/index\|Software Architecture]] | Gives the vocabulary (styles, coupling, sync vs async); this domain stress-tests it under load and failure |
| [[05 AI Engineering/index\|AI Engineering]] | LLM features bring their own rate limits, latency, cost and reliability concerns |
| [[06 Industrial Robotics & Machine Vision/index\|Industrial Robotics & Machine Vision]] | Large image and 3D data volumes drive storage, throughput and cost decisions |
| [[07 Data & AI Platforms/index\|Data & AI Platforms]] | Image pipelines and MLOps are system design in practice: bursts, large files, retries, lineage |

## ✅ Expected capability

I'll consider this domain sufficiently developed when I can:

- [ ] Write measurable functional and non-functional requirements for a service.
- [ ] Estimate load, storage and bandwidth quickly, and state my assumptions.
- [ ] Explain horizontal scaling, load balancing and caching with practical examples.
- [ ] Choose replication, partitioning and consistency levels for different data.
- [ ] Design a queue-based workflow that handles duplicates, retries and poison messages.
- [ ] Explain how rate limiting and high availability protect a system.
- [ ] Design observability for a distributed flow, including alerts.
- [ ] Run a complete design discussion: requirements → estimation → design → failure modes → observability.

## 📈 Learning progress

Track detailed topic-level progress in [[00 Home & Navigation/Learning_Progress|Learning Progress]] and the overall sequence in [[00 Home & Navigation/Learning_Roadmap|Learning Roadmap]].

This page is the navigation hub for System Design. Individual topic notes contain the detailed explanations, estimates, experiments and practical observations from my learning.

## 📚 Key resources

- *Designing Data-Intensive Applications* (Kleppmann): chapters 1, 5, 6, 8, 9
- [Azure cloud design patterns](https://learn.microsoft.com/en-us/azure/architecture/patterns/)
- [The System Design Primer](https://github.com/donnemartin/system-design-primer)
- [Google SRE book](https://sre.google/sre-book/table-of-contents/) for reliability and observability
