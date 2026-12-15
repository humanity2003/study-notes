---
title: "02 · Engineering Foundations"
description: Programming, backend Engineering, databases, networking, distributed systems, DevOps and testing.
aliases:
    -   Engineering Foundations Hub
    -   Core Engineering
tags: 
    - domain
    - foundations
    - engineering-foundations
    - software engineering
---

> [!abstract] Why this domain matters
> Everything else is built on these skills. The aim isn't to become a full-time developer, but to **read the team's code, review pull requests and designs, and build small proofs of concept myself**. Python first, because almost everything on an AI platform's critical path is Python.
>
> My objective is not simply to learn individual technologies. I want to understand how they work, how they interact, how to troubleshoot them and how they influence the architecture of larger systems.
>
> These foundations support my learning in Software Architecture, System Design, AI Engineering and Industrial Robotics & Machine Vision.

---

## 🎯 Learning objectives

By developing these foundations, I should be able to:

    - Write maintainable code using Python, JavaScript and TypeScript.

    - Design and implement backend services and REST APIs.

    - Understand authentication, authorization and API error handling.

    - Work confidently with relational and NoSQL databases.

    - Understand HTTP, TCP/IP, MQTT and WebSocket communication.

    - Explain synchronous and asynchronous communication between components.

    - Understand message queues and distributed communication.

    - Containerise applications and understand basic CI/CD workflows.

    - Write automated tests and improve software quality.

    - Troubleshoot common application, integration and infrastructure issues.

## Subdomains

| Subdomain | Focus | When |
| --- | --- | --- |
| Programming | Python (primary), TypeScript, JavaScript | **Dec 2026 – Jan 2027** |
| Backend Engineering | REST, FastAPI, auth, error handling | Dec 2026 – Jan 2027 |
| Databases | Relational and NoSQL databases, MongoDB, indexing, PostgreSQL (optional) | Jan 2027 |
| DevOps & CI-CD | Docker, application packaging, build pipelines and deployment automation | Jan–Feb 2027 |
| Testing & Quality | pytest, Playwright, test strategy | Throughout, my QA strength |
| Networking | HTTP, TCP/IP, WebSockets, MQTT | As needed |
| Distributed Systems | Communication, queues, sync vs async | Alongside 03 Messaging |
----

## Learning path

### Programming : 
Develop practical programming skills that support backend development, application integration and AI engineering.
- [ ] [[02 Engineering Foundations/Programming/Python|Python]]
- [ ] [[02 Engineering Foundations/Programming/TypeScript|TypeScript]]
- [ ] [[02 Engineering Foundations/Programming/JavaScript|JavaScript]]

Expected outcome: Write structured, maintainable code, understand asynchronous programming and work confidently with APIs, data structures and application logic.

### Backend Engineering

Understand how backend applications expose functionality, process requests and interact with other systems.

- [ ] [[02 Engineering Foundations/Backend Engineering/REST API Design|REST API Design]]
- [ ] [[02 Engineering Foundations/Backend Engineering/API Error Handling|API Error Handling]]
- [ ] [[02 Engineering Foundations/Backend Engineering/Authentication & Authorization|Authentication & Authorization]]
- [ ] FastAPI *(notes planned in `Backend Engineering/FastAPI`)*

Expected outcome: Build backend services, design REST endpoints, validate requests, handle errors and implement appropriate security controls.

### Databases

Understand how applications persist, retrieve and manage data.

- [ ] [[02 Engineering Foundations/Databases/MongoDB|MongoDB]]
- [ ] [[02 Engineering Foundations/Databases/Database Indexing|Database Indexing]]
- [ ] [[02 Engineering Foundations/Databases/PostgreSQL|PostgreSQL]] *(optional)*

Expected outcome: Understand relational and document-oriented data models, design appropriate schemas, write queries and evaluate indexing and performance considerations.

### Networking

Understand how applications and devices communicate across networks.

- [ ] [[02 Engineering Foundations/Networking/HTTP|HTTP]]
- [ ] [[02 Engineering Foundations/Networking/TCP-IP|TCP-IP]]
- [ ] [[02 Engineering Foundations/Networking/WebSockets|WebSockets]]
- [ ] [[02 Engineering Foundations/Networking/MQTT|MQTT]]

Expected outcome: Explain request-response communication, network transport, messaging protocols and real-time communication mechanisms.

### Distributed Systems

Understand how independent components communicate and coordinate their work.

- [ ] [[02 Engineering Foundations/Distributed Systems/Synchronous vs Asynchronous Communication|Synchronous vs Asynchronous Communication]]
- [ ] [[02 Engineering Foundations/Distributed Systems/Distributed Communication|Distributed Communication]]
- [ ] [[02 Engineering Foundations/Distributed Systems/Message Queues|Message Queues]]

Expected outcome: Explain communication patterns, understand the implications of network failures and identify when asynchronous processing is appropriate.

### DevOps & CI-CD

Learn the foundations of packaging, building, testing and deploying software consistently.

- [ ] Docker *(notes planned in `DevOps & CI-CD/Docker`)*
- [ ] GitHub Actions and CI/CD *(planned)*

Expected outcome: Understand how applications move from source code to deployable artefacts and how automated pipelines improve delivery consistency.

### Testing & Quality

- [ ] pytest · Playwright · test strategy · tests in CI *(planned)*

Expected outcome: Design meaningful tests, identify defects early and understand how testing contributes to maintainability and release confidence.

## 🛠️ Practical application

I will reinforce these foundations through small, working implementations rather than relying exclusively on theory.

| Exercise | Engineering skills |
| --- | --- |
| Build a REST API using FastAPI | Python, backend engineering and API design |
| Connect the API to MongoDB (and optionally PostgreSQL) | Database integration and data modelling |
| Implement authentication and error handling | API security and reliability |
| Build a real-time communication example | HTTP, WebSockets and asynchronous programming |
| Implement a queue-based worker | Distributed communication and background processing |
| Containerise a backend application | Docker and application deployment |
| Create a CI/CD pipeline | GitHub Actions and automated testing |

## 🏭 Connection to industrial engineering

These foundations are directly relevant to industrial machine-vision and robotics platforms. Questions I should be able to investigate:

- How does a camera or edge device communicate with a backend service?
- How should an API expose camera configuration and device status?
- How are images and metadata stored and retrieved?
- How should a backend handle large image-processing requests?
- What happens when a network connection is interrupted?
- When should a service use HTTP, MQTT, WebSockets or a message queue?
- How can automated tests verify device integrations and API behaviour?
- How can a software release be built and deployed consistently?

The objective is to understand the underlying engineering mechanisms before evaluating the architecture of the complete platform.

## 🔍 Application to my engineering role

I will use my current engineering environment as a practical reference:

- **Backend:** FastAPI and REST API development.
- **Frontend:** Angular and TypeScript integration.
- **Databases:** MongoDB and data modelling.
- **Cloud:** Azure Functions and Azure Blob Storage.
- **Distributed processing:** Queues and asynchronous workers.
- **Testing:** Playwright, API tests and automated pipelines.
- **AI infrastructure:** Python-based processing and MLOps integration.

The goal is to understand the engineering decisions and interactions between these components, rather than learning each technology in isolation.

## 🔗 Related engineering domains

| Domain | Relationship |
| --- | --- |
| [[03 Software Architecture/index\|Software Architecture]] | Uses these foundations to define system structure, component boundaries and technical decisions |
| [[04 System Design/index\|System Design]] | Applies programming, networking, database and distributed-systems knowledge to larger system problems |
| [[05 AI Engineering/index\|AI Engineering]] | Uses Python, APIs, databases and deployment skills to build AI applications |
| [[06 Industrial Robotics & Machine Vision/index\|Industrial Robotics & Machine Vision]] | Applies networking, programming and backend knowledge to industrial devices and vision systems |
| [[07 Data & AI Platforms/index\|Data & AI Platforms]] | Builds on databases, networking and distributed processing to develop data pipelines and AI infrastructure |

## ✅ Expected capability

I should consider these foundations sufficiently developed when I can:

- [ ] Write and debug practical Python and JavaScript applications.
- [ ] Build and test a backend API using FastAPI.
- [ ] Integrate an application with MongoDB (and optionally PostgreSQL).
- [ ] Explain the difference between HTTP, MQTT and WebSockets.
- [ ] Explain synchronous and asynchronous communication with practical examples.
- [ ] Implement a basic message queue and background worker.
- [ ] Package an application using Docker.
- [ ] Understand and modify a basic CI/CD pipeline.
- [ ] Write unit and integration tests for application components.

## 📈 Learning progress

Track detailed topic-level progress in [[00 Home & Navigation/Learning_Progress|Learning Progress]] and the overall learning sequence in [[00 Home & Navigation/Learning_Roadmap|Learning Roadmap]].

This page is the navigation hub for Engineering Foundations. Individual topic notes contain the detailed explanations, code examples, experiments and practical observations from my learning.

## Key resources

- [Python tutorial](https://docs.python.org/3/tutorial/) · [FastAPI tutorial](https://fastapi.tiangolo.com/)
- [MongoDB docs](https://www.mongodb.com/docs/)
- [Docker getting started](https://docs.docker.com/get-started/) · [GitHub Actions docs](https://docs.github.com/en/actions)
- [pytest docs](https://docs.pytest.org/) · [Playwright for Python](https://playwright.dev/python/)
