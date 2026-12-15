# playground connector offsets

💈 Handle source and sink connectors offsets

Where a connector is in its data: for a source, the position it keeps in  
the system it reads from (a SCN, a binlog position, a file offset); for a  
sink, the consumer group offsets of the topics it consumes.

- **get**: show them
- **alter**: edit them in your editor, then apply
- **reset**: start over from the beginning
- **get-offsets-request-status**: did the last change go through

This uses the first-class offsets API (KIP-875), so it needs CP 7.5 for  
get and CP 7.6 for alter and reset. On older CP the playground falls back  
to kafka-consumer-groups, which only covers sink connectors.

The connector must not be running while its offsets change: alter and  
reset stop it and resume it for you, also when the change is refused  
(the command then exits 1). A connector that was STOPPED stays STOPPED,  
and one that was PAUSED is paused again (`--initial-state` of  
create-or-update: create it STOPPED, alter, then resume it).

🎓 Tip: a sink that reprocesses everything and a source that re-snapshots  
are usually offsets problems, not connector problems. Look here first.

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-offsets-and-lag  
🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%E2%8F%AA-the-lag-of-a-sink-is-stuck

## Usage

```bash
playground connector offsets COMMAND
```

## Commands

- [alter](playground%20connector%20offsets%20alter) - ⛏️ Alter offsets for source and sink connectors
- [get](playground%20connector%20offsets%20get) - 🏹 Get current offsets for source and sink connectors
- [get-offsets-request-status](playground%20connector%20offsets%20get-offsets-request-status) - 👁️‍🗨️ Get the status of the previous offset request
- [reset](playground%20connector%20offsets%20reset) - 🆕 Reset offsets for source and sink connectors


