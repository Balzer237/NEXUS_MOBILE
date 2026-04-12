
# Nexus Mobile App

> A scalable, offline-first mobile experience designed for real-time collaboration and interest-based communities.

---

## Overview

Nexus is a next-generation social platform built around **interest-driven universes** where users can collaborate on projects, grow their expertise, and connect with like-minded people.

This mobile application focuses on delivering a **smooth, resilient, and real-time experience**, even in unstable network conditions.

---

## Core Challenge

One of the biggest technical challenges in this project was:

### Managing **offline-first behavior** alongside **real-time interactions**

The app needed to handle:

- **Unstable or no internet connection**
-  **Real-time chat (Socket-based)**
-  **Event-driven updates (projects, universes, participation requests)**

### The Problem

Traditional approaches break down when:
- The user goes offline → data becomes inconsistent
- Real-time events are missed → UI becomes outdated
- Syncing state leads to conflicts or duplication

### The Solution

A hybrid architecture combining:

- **Local-first persistence** (ObjectBox)
  **Smart synchronization strategies**
- **Real-time communication fallback mechanisms**

Key ideas:
- All critical data is **stored locally first**
- UI always reads from **local database (single source of truth)**
- Background sync reconciles:
  - API data (Axios)
  - Socket events (socket_io_client)
- Conflict resolution handled at domain level

---

## Architecture

### Feature-Based Architecture

The app is structured using a **feature-first approach**, ensuring:

- High modularity
- Scalability
- Clear separation of concerns
  
Each feature contains:
- `data/` → API, local DB (ObjectBox)
- `domain/` → business logic
- `presentation/` → UI & state management

---

## Tech Stack

### Core

- **Flutter** → Cross-platform UI
- **Dart** → Main programming language

### Local Storage

- **ObjectBox**
  - Ultra-fast local database
  - Enables true **offline-first experience**
  - Reactive data streams

### Networking

- **Axios (via Dio-like usage)**
  - REST API communication
  - Interceptors for auth & logging

### Real-Time

- **socket_io_client**
  - Real-time messaging (chat, events)
  - Event-driven updates

---

## Data Flow Strategy

```text
        ┌──────────────┐
        │   UI Layer   │
        └──────┬───────┘
               │
               ▼
     ┌──────────────────┐
     │  Local Database  │  ← Source of Truth
     │   (ObjectBox)    │
     └──────┬───────────┘
            │
   ┌────────┴────────┐
   ▼                 ▼
REST API         Socket Events
(Axios)         (socket.io)

