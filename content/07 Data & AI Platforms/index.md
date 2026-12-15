---
title: "07 · Data & AI Platforms"
description: Data engineering, Azure cloud architecture, MLOps, data infrastructure, pipeline architecture, and data and model quality.
tags:
  - domain
  - mlops
  - platform
---

> [!abstract] Why this domain matters
> This is the platform itself: how images become datasets, datasets become models, and models reach production. Owning **platform outcomes** (turnaround time, annotation cost and quality, evaluation pass rates, deployment frequency) needs fluency here. Data and model quality is where a QA background becomes a rare strength.

## Subdomains

| # | Subdomain | Focus | When |
| --- | --- | --- | --- |
| 00 | Data Engineering | Pipelines, batch vs streaming, event-driven pipelines | Jun 2027 |
| 01 | Cloud Architecture | Azure fundamentals, Functions, Blob Storage, AKS | Jan–Jun 2027 |
| 02 | MLOps | Kubeflow, model registry, deployment, monitoring | **Jun–Sep 2027** |
| 03 | Data Infrastructure | Object storage, data versioning, MongoDB at scale | Jun–Sep 2027 |
| 04 | Pipeline Architecture | Orchestration, queues, reliability, observability | Jun–Sep 2027 |
| 05 | Data & Model Quality ⭐ | Data validation, annotation quality, evaluation metrics, quality gates | **Mar–May 2027** |

## Learning path

### 05 · Data & Model Quality ⭐ *(first, in spring 2027)*
- [ ] Data validation · annotation quality · model evaluation metrics (precision, recall, mAP, IoU) · ML quality gates *(notes planned)*

### 01 · Cloud Architecture
- [ ] [[07 Data & AI Platforms/01 Cloud Architecture/Azure Fundamentals|Azure Fundamentals]]
- [ ] [[07 Data & AI Platforms/01 Cloud Architecture/Azure Blob Storage|Azure Blob Storage]]
- [ ] [[07 Data & AI Platforms/01 Cloud Architecture/Azure Functions|Azure Functions]]
- [ ] [[07 Data & AI Platforms/01 Cloud Architecture/Azure Kubernetes Service|Azure Kubernetes Service]]

### 00 · Data Engineering
- [ ] [[07 Data & AI Platforms/00 Data Engineering/Data Pipelines|Data Pipelines]]
- [ ] [[07 Data & AI Platforms/00 Data Engineering/Batch vs Streaming|Batch vs Streaming]]
- [ ] [[07 Data & AI Platforms/00 Data Engineering/Event Driven Pipelines|Event Driven Pipelines]]

### 03 · Data Infrastructure
- [ ] [[07 Data & AI Platforms/03 Data Infrastructure/Object Storage|Object Storage]]
- [ ] [[07 Data & AI Platforms/03 Data Infrastructure/Data Versioning|Data Versioning]]
- [ ] [[07 Data & AI Platforms/03 Data Infrastructure/MongoDB Architecture|MongoDB Architecture]]

### 02 · MLOps
- [ ] [[07 Data & AI Platforms/02 MLOps/MLOps Fundamentals|MLOps Fundamentals]]
- [ ] [[07 Data & AI Platforms/02 MLOps/Kubeflow|Kubeflow]]
- [ ] [[07 Data & AI Platforms/02 MLOps/Model Registry|Model Registry]]
- [ ] [[07 Data & AI Platforms/02 MLOps/Model Deployment|Model Deployment]]
- [ ] [[07 Data & AI Platforms/02 MLOps/Model Monitoring|Model Monitoring]]

### 04 · Pipeline Architecture
- [ ] [[07 Data & AI Platforms/04 Pipeline Architecture/Pipeline Orchestration|Pipeline Orchestration]]
- [ ] [[07 Data & AI Platforms/04 Pipeline Architecture/Queue Management|Queue Management]]
- [ ] [[07 Data & AI Platforms/04 Pipeline Architecture/Pipeline Reliability|Pipeline Reliability]]
- [ ] [[07 Data & AI Platforms/04 Pipeline Architecture/Pipeline Observability|Pipeline Observability]]

## The platform lifecycle

```mermaid
flowchart LR
  I[Images in<br/>object storage] --> V[Validate &<br/>record metadata]
  V --> A[Annotate]
  A --> D[Versioned<br/>dataset]
  D --> T[Train &<br/>evaluate]
  T --> R[Model<br/>registry]
  R --> P[Deploy]
  P --> M[Monitor<br/>& drift]
  M -.feedback.-> I
```

Each arrow is a place for a **quality gate** and a **KPI**.

## How this connects

- **[[06 Industrial Robotics & Machine Vision/index|06 Industrial Robotics & Machine Vision]]**: the models this platform trains and serves.
- **[[03 Software Architecture/index|03 Software Architecture]]** and **[[04 System Design/index|04 System Design]]**: event-driven design, retries, storage and observability, applied.
- **[[08 Engineering Leadership/index|08 Engineering Leadership]]**: platform KPIs come from this lifecycle.

## Key resources

- *Designing Machine Learning Systems* (Chip Huyen)
- [Kubeflow docs](https://www.kubeflow.org/docs/) · [MLflow docs](https://mlflow.org/docs/latest/)
- [Azure Architecture Center: AI/ML](https://learn.microsoft.com/en-us/azure/architecture/ai-ml/)
- [Evidently](https://docs.evidentlyai.com/) for drift and data quality
