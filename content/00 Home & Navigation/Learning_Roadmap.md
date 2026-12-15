---
title: Learning Roadmap
description: "My learning sequence from December 2026 to January 2028: what I study each month, in which order, and what I produce."
aliases:
  - Roadmap
  - Study Plan
tags:
  - roadmap
  - planning
---

> [!abstract] The plan in one paragraph
> **About 15 hours a week, for about 14 months (Dec 2026 – Jan 2028)**, to build the technical depth and architectural judgement needed to lead a Machine Vision / AI platform. Each month has **one main topic** (hands-on, ~9 h a week), **one side topic** (concepts, ~4 h) and **reading and review** (~2 h). Every month ends with a deliverable, and one capstone project grows throughout.

## 🗺️ The year at a glance

```mermaid
gantt
    title Learning roadmap, Dec 2026 – Jan 2028
    dateFormat YYYY-MM-DD
    axisFormat %b %y
    section Phase 1 · Foundations
    Messaging + LLM APIs           :p1a, 2026-12-01, 31d
    Python + System Design         :p1b, 2027-01-01, 31d
    FastAPI, REST, MongoDB         :p1c, 2027-02-01, 28d
    Docker, CI/CD, testing         :p1d, 2027-03-01, 31d
    section Phase 2 · Vision & quality
    Computer vision                :p2a, 2027-04-01, 30d
    Data & model quality           :p2b, 2027-05-01, 31d
    First GenAI win                :p2c, 2027-06-01, 30d
    section Phase 3 · Platform
    Azure cloud                    :p3a, 2027-07-01, 31d
    MLOps                          :p3b, 2027-08-01, 31d
    Pipeline architecture          :p3c, 2027-09-01, 30d
    Agents and APIs                :p3d, 2027-10-01, 31d
    section Phase 4 · Leadership & portfolio
    Capstone and leadership        :p4a, 2027-11-01, 30d
    Portfolio and case studies     :p4b, 2027-12-01, 31d
    Review and next year           :p4c, 2028-01-01, 31d
```

## 📅 Phases

| Phase | Months | Theme | Outcome |
| --- | --- | --- | --- |
| **1 · Foundations** | Dec 2026 – Mar 2027 | Messaging, Python, backend, data, DevOps, system design | I can build, containerise and test a small backend service, and reason about it as a system |
| **2 · Vision & quality** | Apr – Jun 2027 | Computer vision, data and model quality, first GenAI feature | I can run and evaluate a vision model, define quality gates, and ship one measured GenAI improvement |
| **3 · Platform** | Jul – Oct 2027 | Azure, MLOps, pipelines, RAG and agents | I can explain and improve an image → dataset → model → deployment platform end to end |
| **4 · Leadership & portfolio** | Nov 2027 – Jan 2028 | Capstone, leadership practice, portfolio | I can present the architecture, defend the decisions and show the evidence |

## 🗓️ Month by month

| Month | Main topic (~9 h/week) | Side topic (~4 h/week) | Deliverable | Status |
| --- | --- | --- | --- | --- |
| **Dec 2026** | Messaging & event-driven architecture in JavaScript: pub/sub, queues, delivery guarantees, DLQs | LLM application development: Responses API, streaming, function calling | Working pub/sub, queue and event-driven demos + 5 messaging notes | 🟢 **Now** |
| Jan 2027 | Python foundations: types, Pydantic, pytest, async (redo one LLM experiment in Python) | System design: requirements, estimation, scaling, caching | Python toolkit notes + first capacity estimate | ⚪ Next |
| Feb 2027 | FastAPI, REST API design, MongoDB | System design: distributed data, reliability, rate limiting | **Capstone v1:** FastAPI service storing image metadata in MongoDB | ⚪ |
| Mar 2027 | Docker, GitHub Actions, testing in CI | System design: observability · LLM structured outputs | **Capstone v2:** containerised, with a CI pipeline and tests | ⚪ |
| Apr 2027 | Computer vision: image processing, object detection, segmentation | Industrial AI fundamentals, warehouse automation | **Capstone v3:** runs a pretrained detector and stores detections | ⚪ |
| May 2027 | Data & model quality: validation, annotation quality, evaluation metrics | AI evaluation (LLM evals) | Evaluation report + a **quality gate** in CI | ⚪ |
| Jun 2027 | **First GenAI win:** triage failed test runs or summarise failed checks | Machine vision systems: cameras, calibration, architecture | GenAI feature demoed, with a number attached (time saved, accuracy) | ⚪ |
| Jul 2027 | Azure: Blob Storage, Functions, AKS | Cloud & distributed architecture: containers, Kubernetes, serverless | **Capstone v4:** reads images from cloud storage, event-triggered | ⚪ |
| Aug 2027 | MLOps: Kubeflow, MLflow, model registry, monitoring | Data engineering and data infrastructure | **Capstone v5:** training/evaluation as a pipeline with a model registry | ⚪ |
| Sep 2027 | Pipeline architecture: orchestration, reliability, observability | RAG: embeddings, chunking, retrieval | "Ask the docs" RAG prototype over my own notes | ⚪ |
| Oct 2027 | AI agents and tool calling | API & service architecture: gateways, resilience | Small agent prototype + an AI risk checklist | ⚪ |
| Nov 2027 | **Capstone v6:** LLM step that summarises failed checks; polish | Engineering leadership: KPIs, design reviews (*The Manager's Path*) | End-to-end capstone with ADRs | ⚪ |
| Dec 2027 | Portfolio: case studies and architecture write-ups | MCP and AI security · *Accelerate* | Portfolio pages in `09 Projects & Implementations` | ⚪ |
| Jan 2028 | Review: revisit weak topics, interview practice | Plan the next year | Architecture presentation + next year's roadmap | ⚪ |

**Status key:** 🟢 now · 🟡 in progress · ✅ done · ⏸️ paused · ⚪ planned

## 📖 Reading thread

One book at a time, about 1 hour a week:

1. *Designing Data-Intensive Applications* (Kleppmann): Dec 2026 – Apr 2027
2. *Designing Machine Learning Systems* (Huyen): May – Aug 2027
3. *The Manager's Path* (Fournier): Sep – Oct 2027
4. *Accelerate* (Forsgren, Humble, Kim): Nov – Dec 2027

## 🧱 Capstone thread

One project grows all year in `09 Projects & Implementations/03 Capstone`: an **industrial vision pipeline**.

```mermaid
flowchart LR
  V1[v1 · FastAPI +<br/>MongoDB] --> V2[v2 · Docker +<br/>CI + tests]
  V2 --> V3[v3 · Object<br/>detection]
  V3 --> V4[v4 · Cloud storage,<br/>event-triggered]
  V4 --> V5[v5 · ML pipeline +<br/>model registry]
  V5 --> V6[v6 · LLM summary<br/>of failed checks]
```

Each version gets an entry in its implementation log and, where a real choice was made, an ADR.

## 🧊 Later (2028 and beyond)

Valuable, but beyond "architecture-fluent, not expert". I'll pick these up when a work need appears:

- Design patterns (03 › Design Patterns)
- Robotics: ROS, coordinate systems, sensor fusion, perception
- Edge AI: model optimisation, edge deployment, NVIDIA edge computing
- Industrial safety vision systems
- Digital twins · robot navigation and motion planning · industrial communication protocols
- Multi-agent systems, guardrails, advanced AI observability

## 🔁 How I use this page

| When | What I do |
| --- | --- |
| **Each week** | Log sessions in [[00 Home & Navigation/Weekly_Learning_Log\|Weekly Learning Log]]. Tick topics on the domain pages as I finish notes |
| **End of each month** | Run the monthly review below, update the **Status** column, and adjust the next month if needed |
| **Every 3 months** | Check the phase outcome. Am I on track, or should topics move? |

> [!tip] Monthly review checklist
> - Deliverable completed?
> - Hours spent building vs reading?
> - One concept I can now explain confidently.
> - One question still open.
> - One way I applied the learning at work.
> - Next month's most important deliverable.

**Rules for changing the plan:** a month can slip, but don't run two main topics at once. If a work need makes a later topic urgent, swap months rather than adding a third topic.

## Related pages

- [[index|Engineering Learning Hub]]: the home page
- [[00 Home & Navigation/Learning_Progress|Learning Progress]]: topic-level progress across all domains
- Domain pages: [[02 Engineering Foundations/index|Foundations]] · [[03 Software Architecture/index|Architecture]] · [[04 System Design/index|System Design]] · [[05 AI Engineering/index|AI Engineering]] · [[06 Industrial Robotics & Machine Vision/index|Robotics & Vision]] · [[07 Data & AI Platforms/index|Data & AI Platforms]] · [[08 Engineering Leadership/index|Leadership]]
