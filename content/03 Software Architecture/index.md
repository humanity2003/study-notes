---
title: "03 · Software Architecture"
description: Architecture fundamentals, principles and decisions, messaging, design patterns, service, cloud and distributed architecture.
aliases:
  - Software Architecture Hub
  - Architecture Learning
tags:
  - domain
  - architecture
---

> [!abstract] Why this domain matters
> An engineering manager for an AI platform doesn't need to out-code the team, but does need to **whiteboard the system end to end, review designs and defend trade-offs**. This domain builds that judgement: how systems are shaped, why, and what each choice costs.
>
> My objective is to move beyond implementing individual features and develop the ability to understand system structures, evaluate architectural alternatives, identify technical risks, review design proposals and lead engineering decisions.
>
> This domain builds on [[02 Engineering Foundations/index|Engineering Foundations]] and develops the architectural depth required to lead machine vision, AI and industrial automation platforms.

## 🎯 Learning objectives

By developing these capabilities, I should be able to:

- Explain common software architecture styles and their trade-offs.
- Decompose applications into appropriate components, services and boundaries.
- Evaluate coupling, cohesion and separation of concerns.
- Understand and assess architectural quality attributes.
- Document system structures using C4 diagrams.
- Record and communicate technical decisions through ADRs.
- Design asynchronous communication using messaging and event-driven patterns.
- Understand API, service, cloud and distributed architecture.
- Evaluate reliability, scalability, maintainability, security and operational complexity.
- Challenge architectural proposals and explain the reasoning behind technical decisions.

## Subdomains

| # | Subdomain | Focus | When |
| --- | --- | --- | --- |
| 00 | Architecture Fundamentals | Styles, boundaries, quality attributes | Nov 2026 |
| 01 | Architecture Principles & Decisions | State, C4 diagrams, ADRs, trade-offs | Nov 2026 |
| 02 | Messaging & Event-Driven Architecture | Queues, pub/sub, brokers, guarantees, sagas | **Dec 2026 (now)** |
| 03 | Design Patterns | Creational, structural, behavioural | 2028 |
| 04 | API & Service Architecture | Gateways, service communication, resilience | Oct 2027 → |
| 05 | Cloud & Distributed Architecture | Containers, Kubernetes, serverless | Jun–Sep 2027 |

> [!tip] Current focus: Messaging & Event-Driven Architecture
> Built hands-on in JavaScript: pub/sub, a message queue, then a small event-driven system. Goal: design asynchronous communication for an image-processing pipeline and explain its delivery guarantees.

---

## Learning path

### 00 · Architecture Fundamentals

Understand the principles that influence software structure, component boundaries and maintainability.

- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Architecture Styles|Architecture Styles]]
- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Layered and Hexagonal Architecture|Layered and Hexagonal Architecture]]
- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Separation of Concerns|Separation of Concerns]]
- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Coupling & Cohesion|Coupling & Cohesion]]
- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Quality Attributes|Quality Attributes]]
- [ ] [[03 Software Architecture/00 Architecture Fundamentals/Sync vs Async Communication|Sync vs Async Communication]]

**Expected outcome:** explain common architecture styles and their trade-offs, and how fundamental design principles influence maintainability and system evolution.

### 01 · Architecture Principles & Decisions

Learn how to describe an architecture, evaluate alternatives and document decisions.

- [ ] [[03 Software Architecture/01 Architecture Principles & Decisions/Stateless vs Stateful Services|Stateless vs Stateful Services]]
- [ ] [[03 Software Architecture/01 Architecture Principles & Decisions/C4 Diagrams|C4 Diagrams]]
- [ ] [[03 Software Architecture/01 Architecture Principles & Decisions/Architecture Decision Records|Architecture Decision Records]]
- [ ] [[03 Software Architecture/01 Architecture Principles & Decisions/Trade-off Analysis|Trade-off Analysis]]

**Expected outcome:** create architecture diagrams, document meaningful technical decisions, and explain why one design option was chosen over another.

### 02 · Messaging & Event-Driven Architecture

Understand how distributed components communicate asynchronously and how messaging supports scalable, loosely coupled systems.

- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Messaging Fundamentals|Messaging Fundamentals]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Message Queues|Message Queues]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Publish Subscribe|Publish Subscribe]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Message Brokers|Message Brokers]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Delivery Guarantees|Delivery Guarantees]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Dead Letter Queues|Dead Letter Queues]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Event Ordering|Event Ordering]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Event Driven Architecture|Event Driven Architecture]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Event Sourcing|Event Sourcing]]
- [ ] [[03 Software Architecture/02 Messaging & Event Driven Architecture/Saga Pattern|Saga Pattern]]

**Expected outcome:** design asynchronous workflows and explain delivery guarantees, failure handling, retries, message ordering and eventual consistency.

### 03 · Design Patterns

Understand reusable solutions to recurring design problems and recognise where they help.

- [ ] [[03 Software Architecture/03 Design Patterns/Creational Patterns|Creational Patterns]]
- [ ] [[03 Software Architecture/03 Design Patterns/Structural Patterns|Structural Patterns]]
- [ ] [[03 Software Architecture/03 Design Patterns/Behavioural Patterns|Behavioural Patterns]]

**Expected outcome:** recognise appropriate design patterns, understand their trade-offs, and avoid unnecessary abstraction or over-engineering.

### 04 · API & Service Architecture

Understand how services expose capabilities, interact across boundaries and handle failures.

- [ ] [[03 Software Architecture/04 API & Service Architecture/API Gateway|API Gateway]]
- [ ] [[03 Software Architecture/04 API & Service Architecture/Microservices Communication|Microservices Communication]]
- [ ] [[03 Software Architecture/04 API & Service Architecture/Resilience Patterns|Resilience Patterns]]
- [ ] [[03 Software Architecture/04 API & Service Architecture/Service Discovery|Service Discovery]]

**Expected outcome:** evaluate service boundaries, API exposure, service-to-service communication and resilience mechanisms.

### 05 · Cloud & Distributed Architecture

Understand the infrastructure and deployment approaches that support modern distributed applications.

- [ ] [[03 Software Architecture/05 Cloud & Distributed Architecture/Containerisation|Containerisation]]
- [ ] [[03 Software Architecture/05 Cloud & Distributed Architecture/Kubernetes Architecture|Kubernetes Architecture]]
- [ ] [[03 Software Architecture/05 Cloud & Distributed Architecture/Serverless Architecture|Serverless Architecture]]

**Expected outcome:** evaluate deployment and infrastructure options on scalability, reliability, cost and operational complexity.

---

## 🛠️ Practical application

Architectural knowledge should be reinforced through implementation experiments and design exercises.

| Exercise | Architectural concepts |
| --- | --- |
| Build a pub/sub example | Publishers, subscribers, event distribution and loose coupling |
| Build a message queue with workers | Competing consumers, buffering and asynchronous processing |
| Build a small event-driven system | Event producers, consumers and component interaction |
| Draw a C4 model of a sample platform | System boundaries, containers and component relationships |
| Write three ADRs | Architectural alternatives, decisions and trade-offs |
| Design a resilient processing workflow | Retries, timeouts, failure handling and dead-letter queues |
| Compare synchronous and asynchronous designs | Latency, coupling, complexity and reliability |

### Current implementations

In `03 Software Architecture/Implementations/Messaging/`:

- [[03 Software Architecture/Implementations/Messaging/01-pub-sub.js|01 — Pub/Sub]]
- [[03 Software Architecture/Implementations/Messaging/02-messaging-queue.js|02 — Message Queue]]
- [[03 Software Architecture/Implementations/Messaging/03-event-driven-system.js|03 — Event-Driven System]]

### Architecture experiments

In `09 Projects & Implementations/01 Architecture Experiments/`:

- [[09 Projects & Implementations/01 Architecture Experiments/PubSub Demo/README|Pub/Sub Demo]]
- [[09 Projects & Implementations/01 Architecture Experiments/Event Driven System/README|Event-Driven System]]

## 🏭 Connection to industrial engineering

I use an industrial machine-vision platform as a recurring architecture case study: cameras, edge devices, APIs, image processing, data pipelines and cloud infrastructure. Questions to investigate:

- How should camera devices, backend services and processing workers be separated?
- Where should synchronous API calls be used, and where is asynchronous messaging more appropriate?
- How should image-processing workloads be distributed across workers?
- How should the system handle worker failures, retries and duplicate messages?
- How can the platform scale as the number of cameras or processing requests grows?
- How should device configuration, image metadata and processing results be managed?
- How can reliability and observability be built into the architecture?
- What are the trade-offs between a modular monolith, microservices and event-driven components?

The objective is to evaluate design choices against real industrial constraints, without exposing any employer's confidential architecture or implementation details.

## 🔍 Reference stack for architectural thinking

A typical cloud machine-vision platform combines the layers below. I study each one for its responsibilities, dependencies, failure boundaries, scaling limits and trade-offs:

| Layer | Typical technologies |
| --- | --- |
| Application | Python API service (e.g. FastAPI) and a web frontend (e.g. Angular) |
| Data | Document database (e.g. MongoDB) and object storage (e.g. Azure Blob Storage) |
| Cloud execution | Serverless functions and Kubernetes |
| AI pipeline | Pipeline orchestration (e.g. Kubeflow), annotation workflows, model processing |
| Messaging and scaling | Queues, asynchronous workers, event-driven autoscaling (e.g. KEDA) |
| Device integration | Camera communication, configuration and event handling |
| Engineering practices | CI/CD, automated testing, observability and modular design |

> [!warning] Keep work specifics private
> Notes about my employer's actual systems (diagrams, configurations, decisions) go in a private vault, not on this public site.

## 🔗 Related engineering domains

| Domain | Relationship |
| --- | --- |
| [[02 Engineering Foundations/index\|Engineering Foundations]] | Provides programming, networking, database and distributed-systems foundations |
| [[04 System Design/index\|System Design]] | Applies architectural principles under load and failure: scalability, performance, reliability |
| [[05 AI Engineering/index\|AI Engineering]] | Applies architecture principles to LLM applications, agents and AI services |
| [[06 Industrial Robotics & Machine Vision/index\|Industrial Robotics & Machine Vision]] | Provides the industrial context for machine-vision and robotics systems |
| [[07 Data & AI Platforms/index\|Data & AI Platforms]] | Pipelines and MLOps are event-driven architecture in practice |
| [[08 Engineering Leadership/index\|Engineering Leadership]] | ADRs and trade-off analysis are how architecture decisions are communicated |

## ✅ Expected capability

I'll consider this domain sufficiently developed when I can:

- [ ] Explain major architecture styles and their trade-offs without notes.
- [ ] Decompose a moderately complex application into appropriate components and services.
- [ ] Draw C4 context and container diagrams.
- [ ] Write ADRs that explain meaningful technical decisions.
- [ ] Design an asynchronous workflow using queues and pub/sub.
- [ ] Explain message delivery, retries, ordering and failure handling.
- [ ] Evaluate service boundaries and deployment approaches.
- [ ] Identify architectural risks and operational concerns.
- [ ] Compare design alternatives and defend a technical recommendation.

## 📈 Learning progress

Track detailed topic-level progress in [[00 Home & Navigation/Learning_Progress|Learning Progress]] and the overall sequence in [[00 Home & Navigation/Learning_Roadmap|Learning Roadmap]].

This page is the navigation hub for Software Architecture. Individual topic notes contain the detailed explanations, diagrams, experiments and practical observations from my learning.

## 📚 Key resources

- [Azure Architecture Center](https://learn.microsoft.com/en-us/azure/architecture/): architecture styles and cloud design patterns
- *Designing Data-Intensive Applications* (Kleppmann)
- *Fundamentals of Software Architecture* (Richards & Ford)
- [c4model.com](https://c4model.com/) · [adr.github.io](https://adr.github.io/)
