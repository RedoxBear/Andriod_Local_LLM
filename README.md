# 📱 Andriod_Local_LLM

A little local AI assistant for Android. Ask a question about a document on your phone and see which passage informed the answer.

This repository starts with the architecture and a tiny, runnable SQLite example. The assistant source and phone installer are pending.

## 🌱 Try the idea

The sample note says the community garden opens at 9 a.m. Run the retrieval step with a SQLite CLI that includes FTS5:

```sh
sqlite3 :memory: < examples/garden-hours.sql
```

You should see a row titled `Community garden hours`, followed by the sentence containing the answer. The example uses an in-memory database and needs no model, API key, or network connection.

## 📲 Target devices

The local setup targets **Galaxy S23 series or newer with more than 8 GB of physical RAM**. A 12 GB variant is a good starting point. Check the RAM on your specific model, since some S23 variants have exactly 8 GB. This is a development target. Compatibility testing is pending. [Samsung's S23 memory configurations](https://www.samsung.com/us/support/answer/ANS10003682/)

## 🧩 How it fits together

An Android chat client sends a question to a local orchestrator. The orchestrator looks up relevant passages in SQLite and passes them to a model running on the device. Optional connected tools can use an external knowledge service when enabled.

[Read the architecture](docs/architecture.md) for the request flow and the boundaries between local data and optional network access.

If you want to help, an issue with your device model, physical RAM, and the step you tried is a great place to start. Sample data makes reports easy to reproduce.

The original documentation and example in this repository are available under the [MIT License](LICENSE).
