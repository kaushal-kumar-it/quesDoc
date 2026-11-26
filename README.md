# quesDoc — Enterprise Document Intelligence & Hybrid RAG Platform

<div align="center">

[![Next.js](https://img.shields.io/badge/Next.js-16_App_Router-000000?style=for-the-badge&logo=next.js&logoColor=white)](https://nextjs.org/)
[![FastAPI](https://img.shields.io/badge/FastAPI-0.115%2B-009688?style=for-the-badge&logo=fastapi&logoColor=white)](https://fastapi.tiangolo.com/)
[![LangGraph](https://img.shields.io/badge/LangGraph-StateGraph-1C3C3C?style=for-the-badge&logo=langchain&logoColor=white)](https://www.langchain.com/langgraph)
[![Google Gemini](https://img.shields.io/badge/Google_Gemini-3.6_Flash-4285F4?style=for-the-badge&logo=google&logoColor=white)](https://deepmind.google/technologies/gemini/)
[![Pinecone](https://img.shields.io/badge/Pinecone-Serverless_Vector_DB-000000?style=for-the-badge&logo=pinecone&logoColor=white)](https://www.pinecone.io/)
[![Supabase](https://img.shields.io/badge/Supabase-PostgreSQL_%26_Storage-3ECF8E?style=for-the-badge&logo=supabase&logoColor=white)](https://supabase.com/)

**Production-grade, agentic Retrieval-Augmented Generation (RAG) platform combining an interactive Next.js 16 user interface with a 10-node cyclic LangGraph FastAPI backend. Features structure-aware document parsing, Reciprocal Rank Fusion (RRF), FlashRank neural reranking, Bring-Your-Own-Key (BYOK) Gemini execution, and automated LLM-as-a-judge evaluation.**

</div>

---

## Table of Contents

- [Overview](#overview)
- [System Architecture](#system-architecture)
  - [Full-Stack Data Flow](#1-full-stack-data-flow)
  - [Agentic LangGraph Quality Loop](#2-agentic-langgraph-quality-loop)
- [Core Capabilities](#core-capabilities)
- [Monorepo Structure](#monorepo-structure)
- [Subsystems & Engineering Highlights](#subsystems--engineering-highlights)
- [Quick Start Guide](#quick-start-guide)
- [API Reference](#api-reference)
- [Automated Testing](#automated-testing)
- [Production Deployment](#production-deployment)

---

## Overview

**quesDoc** is a full-stack document intelligence platform designed to eliminate hallucinations and extract precise facts from complex enterprise documents (PDFs with merged multi-column tables, Word documents, PowerPoint presentations, Excel spreadsheets, CSVs, and raw text).

The application is architected as a monorepo consisting of:
1. **`RagFrontend`**: Modern Next.js 16 client with real-time Server-Sent Events (SSE) streaming, interactive citation inspector pills (`[1]`, `[2]`), BYOK modal configuration, and evaluation dashboards.
2. **`RagBackend`**: Async FastAPI service orchestrating a 10-node cyclic LangGraph state machine, dense vector search via Pinecone Inference (`llama-text-embed-v2`, 1024-dim), Postgres Full-Text Search, FlashRank neural reranking, and Supabase cloud storage.

---

## System Architecture

### 1. Full-Stack Data Flow

```mermaid
graph TD
    Client[Next.js 16 Frontend<br/>Tailwind CSS v4 + SWR] -->|HTTPS REST / SSE Stream| API[FastAPI Async Backend]
    Client -->|User Auth & Tokens| SupaAuth[Supabase Auth]
    
    subgraph "Backend Orchestration Layer"
        API --> Engine[RAG Engine & LangGraph State Machine]
        Engine --> Cache[In-Memory TTL Semantic Query Cache]
        Engine --> Checkpointer[PostgresSaver / MemorySaver Checkpointer]
    end
    
    subgraph "Retrieval & AI Services"
        Engine --> Dense[Pinecone Serverless Vector DB<br/>llama-text-embed-v2 1024d]
        Engine --> Sparse[PostgreSQL Full-Text Search]
        Engine --> RRF[Reciprocal Rank Fusion k=60]
        Engine --> Reranker[FlashRank Neural Ranker]
        Engine --> LLM[Google Gemini 3.6 / 2.5 Flash & Pro]
    end
    
    subgraph "Persistence Tier"
        API --> Storage[Supabase Storage Buckets]
        API --> Postgres[(Supabase PostgreSQL)]
    end
