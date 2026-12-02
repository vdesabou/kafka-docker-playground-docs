# playground topic

🗳 Topic commands

Produce, consume and manage topics without dealing with the kafka-\* shell  
scripts: the bootstrap server, the security properties and the schema  
registry url are all derived from the running environment, so the same  
command works on plaintext, on sasl-ssl and on Confluent Cloud.

**📤 Get data in**

- **produce**: generate records from a schema, or from your own data
- **create**: create a topic with the partitions you need

**📥 Get data out**

- **consume**: read from the beginning, deserialising automatically
- **get-number-records**: count what is in the topic
- **wait-for-records**: wait until the topic contains N records
- **get-offsets**: earliest and latest offsets per partition
- **compare**: a topic and its replica, is everything replicated?
- **display-consumer-offsets**: read the internal offsets topic

**🔧 Manage**

- **list / describe / alter / delete**
- **reassign / elect-leader**: move replicas between brokers, move leaders
- **dump-log**: the batches of a partition on disk: producers, transactions, sizes
- **dlq inspect / replay**: dead letter queue grouped by error, and replay
- **set-schema-compatibility**: compatibility of the topic subjects
- **tag**: stream catalog tags (Confluent Cloud only)
- **business-metadata**: stream catalog business metadata (Confluent Cloud only)

Serialisation is handled for you: 'produce' registers the schema you give  
it and 'consume' works out from the payload whether it is avro, protobuf,  
json schema or plain text.

🎓 Tip: in an example script, 'consume `--min-expected-messages` N' is the  
assertion that the data made it through; it fails the run if it did not.

## Usage

```bash
playground topic COMMAND
```

## Topic commands

- [add-partitions](playground%20topic%20add-partitions) - ➕ Add partitions to an existing topic
- [alter](playground%20topic%20alter) - 🪛 Alter topic config
- [business-metadata](playground%20topic%20business-metadata) - 📇 Stream Catalog business metadata (Confluent Cloud only)
  - [create](playground%20topic%20business-metadata%20create) - 🆕 Create a business metadata definition, applicable to topics
  - [delete](playground%20topic%20business-metadata%20delete) - ❌ Delete a business metadata definition
  - [list](playground%20topic%20business-metadata%20list) - 📇 List business metadata definitions
  - [remove](playground%20topic%20business-metadata%20remove) - 🧽 Remove a business metadata definition (and its values) from a topic
  - [search](playground%20topic%20business-metadata%20search) - 🔎 Search topics whose attribute value starts with a prefix
  - [set](playground%20topic%20business-metadata%20set) - ✍️ Set the attribute values of a business metadata definition on a topic
  - [show](playground%20topic%20business-metadata%20show) - 🔎 Show the business metadata of a topic
- [check-format](playground%20topic%20check-format) - 🧬 Check the format of the records of a topic, from their bytes
- [compare](playground%20topic%20compare) - 🔀 Compare a topic with its replica: is everything replicated?
- [consume](playground%20topic%20consume) - 📥 Consume topic from beginning
- [create](playground%20topic%20create) - 🆕 Create topic
- [delete](playground%20topic%20delete) - ❌ Delete topic and associated schema/subject if applicable
- [describe](playground%20topic%20describe) - 🔬 Describe topic
- [display-consumer-offsets](playground%20topic%20display-consumer-offsets) - 📭 Display content of __consumer_offsets topic
- [dlq](playground%20topic%20dlq) - 📬 Dead letter queue commands
  - [inspect](playground%20topic%20dlq%20inspect) - 🩺 Show what is in a dead letter queue, grouped by error
  - [replay](playground%20topic%20dlq%20replay) - 🔁 Produce the records of a dead letter queue again
- [dump-log](playground%20topic%20dump-log) - 🔬 Dump the log segments of a partition: batches, producers, transactions
- [elect-leader](playground%20topic%20elect-leader) - 👑 Elect the leaders of a topic
- [get-number-records](playground%20topic%20get-number-records) - 💯 Get number of records in a topic
- [get-offsets](playground%20topic%20get-offsets) - 📍 Get earliest and latest offsets per partition of a topic
- [get-size](playground%20topic%20get-size) - 📏 Get size of topics
- [list](playground%20topic%20list) - 🔘 List topics
- [produce](playground%20topic%20produce) - 📤 Produce to a topic
- [reassign](playground%20topic%20reassign) - 🔀 Move the replicas of a topic to other brokers
- [set-schema-compatibility](playground%20topic%20set-schema-compatibility) - 🛡️ Change topic's schema compatibility
- [tag](playground%20topic%20tag) - 🏷️ Stream Catalog tags (Confluent Cloud only)
  - [add](playground%20topic%20tag%20add) - 🏷️ Assign a tag to a topic
  - [create](playground%20topic%20tag%20create) - 🆕 Create a tag definition
  - [delete](playground%20topic%20tag%20delete) - ❌ Delete a tag definition
  - [list](playground%20topic%20tag%20list) - 🏷️ List tag definitions
  - [remove](playground%20topic%20tag%20remove) - 🧽 Remove a tag from a topic
  - [search](playground%20topic%20tag%20search) - 🔎 Search topics (or schema fields) having a tag
  - [show](playground%20topic%20tag%20show) - 🔎 Show tags assigned to a topic
- [wait-for-records](playground%20topic%20wait-for-records) - ⏳ Wait for a topic to contain a minimum number of records


