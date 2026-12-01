# playground broker feature

🏷️ Feature levels of the cluster

Read and change the finalized level of a feature (wraps kafka-features):  
metadata.version, eligible.leader.replicas.version (KIP-966),  
share.version (Queues for Kafka), transaction.version, group.version…

- **get**: finalized and supported levels (all features, or `--feature`)
- **upgrade**: finalize a higher level
- **downgrade**: finalize a lower level (0 disables a feature that allows it)

🎓 Tip: `playground broker describe` also prints the feature levels.

## Usage

```bash
playground broker feature COMMAND
```

## Kafka commands

- [downgrade](playground%20broker%20feature%20downgrade) - ⬇️ Finalize a lower level of a feature (kafka-features downgrade)
- [get](playground%20broker%20feature%20get) - 🔎 Finalized and supported levels of the features
- [upgrade](playground%20broker%20feature%20upgrade) - ⬆️ Finalize a higher level of a feature (kafka-features upgrade)


