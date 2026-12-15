---
title: "05 · AI Engineering"
description: LLM fundamentals, application development, RAG, agents, MCP, and production AI engineering.
tags:
  - domain
  - ai-engineering
---

> [!abstract] Why this domain matters
> GenAI is changing how platforms and teams work. The aim is to **build useful LLM features with measurable value**: triaging failed test runs, summarising failed data checks, assisted annotation. I also want to judge GenAI proposals with confidence, cost and risk included.

## Subdomains

| # | Subdomain | Focus | When |
| --- | --- | --- | --- |
| 00 | Foundations | How LLMs work, tokens, embeddings, transformers | Dec 2026 |
| 01 | LLM Application Development | APIs, streaming, function calling, structured output, errors | **Dec 2026 (now)** |
| 02 | Knowledge Retrieval & RAG | Embeddings, chunking, retrieval, vector databases | Jun–Sep 2027 |
| 03 | AI Agents | Tool calling, orchestration, multi-agent | Jun–Sep 2027 |
| 04 | MCP & Agent Ecosystem | MCP servers and clients, skills | Oct 2027 → |
| 05 | Advanced AI Engineering | Evaluation, guardrails, security, observability | Mar–May 2027 (evaluation), then Oct 2027 → |
| 06 | Production AI Engineering | Cost, deployment, monitoring, reliability | With the first GenAI win (~May 2027) |

## Learning path

### 00 · Foundations
- [ ] [[05 AI Engineering/00 Foundations/LLM Fundamentals|LLM Fundamentals]]
- [ ] [[05 AI Engineering/00 Foundations/Tokenization|Tokenization]]
- [ ] [[05 AI Engineering/00 Foundations/Embeddings|Embeddings]]
- [ ] [[05 AI Engineering/00 Foundations/Transformers|Transformers]]

### 01 · LLM Application Development
- [ ] [[05 AI Engineering/01 LLM Application Development/Prompting Basics|Prompting Basics]]
- [ ] [[05 AI Engineering/01 LLM Application Development/OpenAI API|OpenAI API]]
- [ ] [[05 AI Engineering/01 LLM Application Development/Responses API|Responses API]]
- [ ] [[05 AI Engineering/01 LLM Application Development/Streaming|Streaming]]
- [ ] [[05 AI Engineering/01 LLM Application Development/Structured Outputs|Structured Outputs]]
- [ ] [[05 AI Engineering/01 LLM Application Development/Function Calling|Function Calling]]
- [ ] [[05 AI Engineering/01 LLM Application Development/Error Handling|Error Handling]]
- [ ] [[05 AI Engineering/01 LLM Application Development/AI Application Architecture|AI Application Architecture]]

### 02 · Knowledge Retrieval & RAG
- [ ] [[05 AI Engineering/02 Knowledge Retrieval & RAG/RAG Fundamentals|RAG Fundamentals]]
- [ ] [[05 AI Engineering/02 Knowledge Retrieval & RAG/Embedding Models|Embedding Models]]
- [ ] [[05 AI Engineering/02 Knowledge Retrieval & RAG/Vector Databases|Vector Databases]]
- [ ] [[05 AI Engineering/02 Knowledge Retrieval & RAG/Chunking Strategies|Chunking Strategies]]
- [ ] [[05 AI Engineering/02 Knowledge Retrieval & RAG/Retrieval Strategies|Retrieval Strategies]]

### 03 · AI Agents
- [ ] [[05 AI Engineering/03 AI Agents/Agent Fundamentals|Agent Fundamentals]]
- [ ] [[05 AI Engineering/03 AI Agents/Tool Calling|Tool Calling]]
- [ ] [[05 AI Engineering/03 AI Agents/Agent Orchestration|Agent Orchestration]]
- [ ] [[05 AI Engineering/03 AI Agents/Multi Agent Systems|Multi Agent Systems]]

### 04 · MCP & Agent Ecosystem
- [ ] [[05 AI Engineering/04 MCP & Agent Ecosystem/MCP Fundamentals|MCP Fundamentals]]
- [ ] [[05 AI Engineering/04 MCP & Agent Ecosystem/MCP Servers|MCP Servers]]
- [ ] [[05 AI Engineering/04 MCP & Agent Ecosystem/MCP Clients|MCP Clients]]
- [ ] [[05 AI Engineering/04 MCP & Agent Ecosystem/Claude Skills|Claude Skills]]

### 05 · Advanced AI Engineering
- [ ] [[05 AI Engineering/05 Advanced AI Engineering/Evaluation|Evaluation]] ⭐ *my QA background applies directly*
- [ ] [[05 AI Engineering/05 Advanced AI Engineering/Guardrails|Guardrails]]
- [ ] [[05 AI Engineering/05 Advanced AI Engineering/AI Security|AI Security]]
- [ ] [[05 AI Engineering/05 Advanced AI Engineering/AI Observability|AI Observability]]

### 06 · Production AI Engineering
- [ ] [[05 AI Engineering/06 Production AI Engineering/Cost Optimization|Cost Optimization]]
- [ ] [[05 AI Engineering/06 Production AI Engineering/Deployment|Deployment]]
- [ ] [[05 AI Engineering/06 Production AI Engineering/LLM App Monitoring|LLM App Monitoring]]
- [ ] [[05 AI Engineering/06 Production AI Engineering/LLM App Reliability|LLM App Reliability]]

## Current focus

**LLM application development** through the organisation's OpenAI-compatible AI gateway: Responses API, streaming, function calling, tool execution and error handling. Then structured outputs, which lead straight to the first GenAI win: triaging failed test runs into categories.

## Ground rules

- Use the organisation's approved gateway and models for work; keep URLs and keys in `.env`, never in these notes.
- Don't send confidential data until the data rules are confirmed.
- Keep model names in configuration; they change every few months.
- A GenAI feature isn't a win until it has a number attached: time saved, defects caught, cost per run.

## How this connects

- **[[04 System Design/index|04 System Design]]**: retries, rate limits, caching and observability apply directly to LLM calls.
- **[[07 Data & AI Platforms/index|07 Data & AI Platforms]]**: evaluation and data quality connect to ML quality gates.
- **[[06 Industrial Robotics & Machine Vision/index|06 Industrial Robotics & Machine Vision]]**: vision-language and foundation models for pre-labelling.

## Key resources

- [OpenAI: Text generation](https://platform.openai.com/docs/guides/text) · [Function calling](https://platform.openai.com/docs/guides/function-calling) · [Structured outputs](https://platform.openai.com/docs/guides/structured-outputs)
- [Anthropic: Prompt engineering overview](https://docs.claude.com/en/docs/build-with-claude/prompt-engineering/overview)
- [Hugging Face Learn](https://huggingface.co/learn): LLM and agents courses
- [Model Context Protocol](https://modelcontextprotocol.io/)
