# playground client-metrics

📡 Client metrics subscriptions (KIP-714)

Kafka clients (Java 3.7+, librdkafka 2.6+) push their own metrics to the  
brokers, for the metrics named in a subscription, at its interval, when its  
match selector matches them (client_id, client_software_name, ...). The  
broker hands them to a receiver: on Confluent Platform, the Confluent  
telemetry reporter (confluent.telemetry.external.client.metrics.push.enabled),  
which sends them to Control Center (Prometheus). Wraps kafka-client-metrics.  
Works on plaintext, secured environments and cfk.

- **create**: create or update a subscription (metrics, interval, match)
- **list**: subscriptions
- **describe**: metrics, interval and match of a subscription
- **delete**: delete a subscription

🎓 Tip: the broker counts the pushes in  
kafka.network:type=RequestMetrics,name=RequestsPerSec,request=PushTelemetry  
(playground get-jmx-metrics -c broker -d kafka.network).

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/other/client-metrics

## Usage

```bash
playground client-metrics COMMAND
```

## Topic commands

- [create](playground%20client-metrics%20create) - 🆕 Create or update a client metrics subscription
- [delete](playground%20client-metrics%20delete) - 🗑️ Delete a client metrics subscription
- [describe](playground%20client-metrics%20describe) - 🔬 Describe client metrics subscriptions: metrics, interval and match
- [list](playground%20client-metrics%20list) - 📡 List client metrics subscriptions


