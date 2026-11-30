# playground share-group

📬 Share group commands (Queues for Kafka, KIP-932)

The consumers of a share group read the same partitions together: each  
record is acquired by one consumer at a time and acknowledged one by one  
(accept, release or reject), so the number of consumers is not limited by  
the number of partitions. Share groups need CP 8.2 or later (enabled by  
default from CP 8.4) or Confluent Cloud. Works on plaintext, secured  
environments, cfk and Confluent Cloud.

- **enable**: finalize share.version (`--dlq`: level 2)
- **list**: share groups
- **describe**: start offset and lag, `--members`, `--state`
- **consume**: a share consumer: accept, `--release`, `--reject`
- **config**: get or set the configs of a group
- **reset-offsets**: move the start offset of a group
- **delete**: delete a group, or its offsets for one topic

🎓 Tip: a share group starts at the latest offset by default, set  
share.auto.offset.reset=earliest with `playground share-group config set`  
to read the records already in the topic.

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/other/queues-for-kafka

## Usage

```bash
playground share-group COMMAND
```

## Topic commands

- [config](playground%20share-group%20config) - ⚙️ Configs of a share group
  - [get](playground%20share-group%20config%20get) - 🔎 Get the configs set on a share group
  - [set](playground%20share-group%20config%20set) - ✏️ Set a config on a share group
- [consume](playground%20share-group%20consume) - 📥 Consume a topic with a share consumer
- [delete](playground%20share-group%20delete) - 🗑️ Delete a share group, or its offsets for one topic
- [describe](playground%20share-group%20describe) - 🔬 Describe share group
- [enable](playground%20share-group%20enable) - 🔓 Enable share groups on the cluster
- [list](playground%20share-group%20list) - 📬 List share groups
- [reset-offsets](playground%20share-group%20reset-offsets) - ⏪ Reset the start offset of a share group


