# playground streams

🌊 Kafka Streams commands

Look at the Kafka Streams applications of the running example (the  
instances of other/kafka-streams, or the Streams containers of a  
reproduction model), from what the Kafka Streams library logs and from  
their consumer group: no JMX, no code in the application.

- **status**: state of each instance, rebalances, threads, active and standby tasks, restoration, known errors
- **group**: the streams group of an application (group.protocol=streams, KIP-1071): state, members, tasks, lag
- **group-config**: the configs of a streams group (standby replicas, session timeout...), set on the broker

🎓 Tip: the same Kafka Streams view of a customer's log files is in  
`playground analyze logs` (🌊 Kafka Streams section).

## Usage

```bash
playground streams COMMAND
```

## Kafka Streams commands

- [group](playground%20streams%20group) - 👥 Describe the streams group of a Kafka Streams application (KIP-1071)
- [group-config](playground%20streams%20group-config) - ⚙️ Show or change the configs of a streams group (KIP-1071)
- [status](playground%20streams%20status) - 🌊 Show the state of the Kafka Streams instances


