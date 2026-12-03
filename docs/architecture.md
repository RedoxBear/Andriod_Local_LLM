# Architecture

Mobile inference, document lookup, and conversation memory run on the same Android device. A chat client connects to the local services through a loopback endpoint.

```mermaid
flowchart LR
    Client[Android chat client] --> Orchestrator[Local orchestrator]
    Orchestrator --> Retrieval[Retrieval and memory service]
    Retrieval --> SQLite[(Local SQLite database)]
    Orchestrator --> Model[On-device llama.cpp]
    Retrieval -. Connected mode only .-> External[Optional external knowledge service]
```

## A local document question

1. The chat client sends a question to the orchestrator.
2. The retrieval service searches indexed document passages. The [SQLite example](../examples/garden-hours.sql) illustrates keyword lookup using FTS5. The wider design also supports vector retrieval.
3. The orchestrator gives the selected passages to the on-device model.
4. The client shows the answer with a reference to the source passage.

## Data and network access

| Component | Role |
|---|---|
| Local document and memory database | SQLite stores indexed passages and saved memory on the device. |
| Reference knowledge database | An optional read-only SQLite database that can be queried on-device after it is obtained. |
| External knowledge service | An optional network connector for live lookup. A connected request can send search terms to that service. |

Offline mode is designed to allow local inference and retrieval while blocking outbound tool calls. Connected mode permits configured external lookups. Model inference stays on the device in either mode.

The design binds local services to loopback. Other apps on the same device can potentially reach unauthenticated endpoints. Authentication and end-to-end checks for direct tool calls are part of the implementation release work.
