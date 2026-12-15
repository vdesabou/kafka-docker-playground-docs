# playground topic produce

📤 Produce to a topic

See video tutorial https://youtu.be/mbzHCewG_XE

Generates records for you rather than making you write them. Give it  
a schema, in avro, json schema or protobuf, and it registers the  
schema and produces `--nb-messages` records of realistic random data.  
The topic is created if it does not exist.

With avro, json schema and protobuf, the values are picked from the  
field names (email, phone, city, country, url, uuid, price, age,  
description…), with avro and protobuf a plain id or count stays a  
sequence. With json schema, every record is valid for the Schema  
Registry validator (formats, bounds, Connect annotations, oneOf,  
if/then/else on an enum…, see @predefined-schemas/json-schema/complex.json).  
With protobuf, the records are the  
proto3 JSON of the first message of the schema: enums, maps, oneofs,  
well-known types, google/type and confluent/type/decimal imports are  
supported (see @predefined-schemas/protobuf/complex.proto).

With avro, to choose the generator of a field, add a faker attribute  
to it, any method of https://fakerjs.dev/api/ with its  
arguments, also for decimals, dates and timestamps (see examples and  
@predefined-schemas/avro/customer.avsc):  
{"name": "flight", "type": "string", "faker": "airline.flightNumber"}  
{"name": "qty", "type": "int", "faker": "number.int({ min: 1, max: 6 })"}

With json schema, the faker attribute is a method, or a method with its  
arguments as a JSON array:  
"flight": {"type": "string", "faker": "airline.flightNumber"}  
"qty": {"type": "integer", "faker": {"number.int": [{"min": 1, "max": 6}]}}

Three ways to say what to send:

- **a schema on stdin**: generated data matching that schema
- `--value <predefined>`: one of the bundled schemas
- `--forced-value '{...}'`: your exact payload, %g being the index

🎓 Tip: pipe the schema with a quoted heredoc, \<\< 'EOF', so that the  
%g placeholders survive the shell.

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-topic-produce  
🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%F0%9F%93%A8-produce-realistic-test-data

## Usage

```bash
playground topic produce [OPTIONS]
```

## Options

#### `--key KEY`

🗝️ Key to use. If not set, no key is used.

🔥 You can either:

- Set your own schema (avro, json-schema, protobuf) within single quotes (see examples)

- You can also generate json data using json or sql format using syntax from https://github.com/MaterializeInc/datagen

- You can also generate json data using syntax from https://github.com/vdesabou/avro-random-generator (same as datagen source connector). Its "regex" uses the dk.brics.automaton syntax: write a literal @ as [@] (a bare @ means any string)

- Use completion to select predefined schemas (or use your own schema file) 🎓 Tip: use `<tab>` completion to trigger fzf completion

- Directly set payload ("%g" can be used to generate a counter)

In case of 'raw' data (i.e not using schema):

If the key contain a number, it will be used as starting point and incremented for each record.

Example: key1 will start with key1, then key2, etc..  
Example: mykey-10-suffix will start with mykey-10-suffix then mykey-11-suffix, etc..

"%g" can also be used to generate a counter

Example: key%g will start with key1, then key2, etc..

Otherwise, the key will be same for all records.

#### `--value VALUE`

🔥 You can either:

- Set your own schema (avro, json-schema, protobuf) with stdin (see example section).

- You can also generate json data using json or sql format using syntax from https://github.com/MaterializeInc/datagen

- You can also generate json data using syntax from https://github.com/vdesabou/avro-random-generator (same as datagen source connector). Its "regex" uses the dk.brics.automaton syntax: write a literal @ as [@] (a bare @ means any string)

- Use completion to select predefined schemas (or use your own schema file) 🎓 Tip: use `<tab>` completion to trigger fzf completion

- Directly set payload ("%g" can be used to generate a counter)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `-`

#### `--value-format VALUE-FORMAT`

🔮 Format of `--value`, instead of detecting it from its content

Detection looks for keywords (proto3 or proto2, or a protobuf message declaration, "type": "object" or "$schema", "_meta", CREATE TABLE, arg.properties,  
"type": "record"), so a raw payload containing one of them is not sent as raw data:  
use `--value-format` raw in that case.

Cannot be used with `--derive-value-schema-as`.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `avro`, `json-schema`, `protobuf`, `json`, `sql`, `datagen`, `raw`

#### `--key-format KEY-FORMAT`

🔮 Format of `--key`, instead of detecting it from its content (see `--value-format`)

Cannot be used with `--derive-key-schema-as`.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `avro`, `json-schema`, `protobuf`, `json`, `sql`, `datagen`, `raw`

#### `--verbose, -v`

🐞 Show command being ran.

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--nb-messages NB-MESSAGES`

💯 Number of messages to produce (default is 1), greater than 0 or -1

🎓  - if \> `<value of --max-nb-messages-per-batch>` (default 300000), messages will be sent in batches of `<value of --max-nb-messages-per-batch>` (default 300000) records

- if you set it to -1, an infinite number of records will also be sent in batches

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `1`

#### `--max-nb-messages-per-batch MAX-NB-MESSAGES-PER-BATCH`

🔼 Max number of messages to send per batch when `--nb-messages` \> `--max-nb-messages-per-batch`  
if `--nb-messages` is set to -1, this is the number of messages sent per batch  
default is 300000

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `300000`

#### `--max-nb-messages-to-generate MAX-NB-MESSAGES-TO-GENERATE`

🔨 Max number of different messages to generate.

- when json or sql datagen format is used, default is 1000
- when `--record-size` is set (avro, json-schema, protobuf, datagen), default is 100
- when `--nb-messages` is set to -1, default is 1000 (at most)
- otherwise default is 100000

#### `--sleep-time-between-batch SLEEP-TIME-BETWEEN-BATCH`

💤 Sleep time in seconds between batches  
default is 0

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `0`

#### `--throughput, --rate THROUGHPUT`

🐢 Maximum number of records per second (default is 0, no limit), alias `--rate`

Useful with `--nb-messages` -1 or `--duration` to get a steady flow of records, for example:

`playground topic produce -t a-topic --nb-messages -1 --throughput 10 --value '{"id": %g}'`

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `0`

#### `--duration DURATION`

⏱️ Stop producing after this time: seconds, or a number with a unit s, m or h (e.g. 90s, 10m, 1h)

Without `--nb-messages`, the records are produced until then (`--nb-messages` -1). With  
`--nb-messages` N, the first of the two ends it.

#### `--background`

🌙 Produce in the background: the command returns once the schemas are registered and the  
topic is created, the records flow until `--duration`, `--nb-messages` or `--stop` (without  
`--nb-messages`, until `--duration` or `--stop`)

Steady traffic while you inject a fault (broker rolling-restart, debug block-traffic,  
debug dns, debug clock...), then judge the result with connector reconcile or topic consume.  
The log, the progress and how to stop it are printed.

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--stop`, `--status`

#### `--stop`

🛑 Stop the background producers of `--topic`, and print what they produced (also collects  
the result of the ones that already ended)

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--background`, `--status`

#### `--status`

🔎 The background producers of `--topic`: running or ended, records sent so far, rate, log

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--background`, `--stop`

#### `--nb-partitions NB-PARTITIONS`

🔢 Number of partitions for the topic. (default is 1 when the topic is created)

❌ Important: if the topic exists with another number of partitions, it is re-created when it  
is empty, and the command fails when it is not.

#### `--compression-codec COMPRESSION-CODEC`

🤐 The compression codec: either 'gzip', 'snappy', 'lz4', or 'zstd'  
If not set, there is no compression

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `gzip`, `snappy`, `lz4`, `zstd`

#### `--compatibility COMPATIBILITY`

Schema Registry compatibility rule

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `BACKWARD`, `BACKWARD_TRANSITIVE`, `FORWARD`, `FORWARD_TRANSITIVE`, `FULL`, `FULL_TRANSITIVE`, `NONE`

#### `--key-subject-name-strategy KEY-SUBJECT-NAME-STRATEGY`

Key Subject Name Strategy

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `TopicNameStrategy`, `RecordNameStrategy`, `TopicRecordNameStrategy`

#### `--value-subject-name-strategy VALUE-SUBJECT-NAME-STRATEGY`

Value Subject Name Strategy

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `TopicNameStrategy`, `RecordNameStrategy`, `TopicRecordNameStrategy`

#### `--headers HEADERS`

🚏 Headers to use for all records. If not set, no header is used.

Example: `--headers` "header1:value1,header2:value2"

Header keys and values cannot contain "," or ":" (they are the separators).

Note: CP 7.2+ is required.

#### `--forced-key FORCED-KEY`

☢️ Key to use for all records. Without `--key`, it is sent as a string (no schema).

🎓 Tip: use `--generate-only` first with avro, json-schema or protobuf to get skeleton of messages and then use `--forced-key` to send the message you need.

#### `--forced-value FORCED-VALUE`

☢️ Value to use for all records.

With a schema on stdin (a heredoc) or in `--value`, the records are sent with that schema; without one, it is  
the raw payload itself. An open stdin with nothing to read is not waited on.

🎓 Tip: use `--generate-only` first with avro, json-schema or protobuf to get skeleton of messages and then use `--forced-value` to send the message you need.

#### `--generate-only`

🚪 Only generate messages without sending to kafka topic.

Used with `--forced-value`, this is a powerful way to send specific messages.

#### `--tombstone`

⚰️ Generate tombstone (record with null value).

Setting `--key` is recommended when this flag is used.  
If not set, the key will also be null, hence generating a null record (both key and value being null)

Note: CP 7.2+ is required.

#### `--schema-id-in-header`

🎯 Include schema ID in kafka header.

Uses HeaderSchemaIdSerializer for value.schema.id.serializer

Note: CP 8.1.1+ is required, and a value with a schema (avro, json-schema or protobuf).

#### `--validate`

☑️ Validate schema according to connect sink converter used

#### `--derive-key-schema-as DERIVE-KEY-SCHEMA-AS`

🪄 Use playground schema derive-schema command to deduce schema from key payload

Possible values:

- AVRO
- JSON (json schema)
- PROTOBUF

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `AVRO`, `JSON`, `PROTOBUF`

#### `--derive-value-schema-as DERIVE-VALUE-SCHEMA-AS`

🪄 Use playground schema derive-schema command to deduce schema from value payload

Possible values:

- AVRO
- JSON (json schema)
- PROTOBUF

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `AVRO`, `JSON`, `PROTOBUF`

#### `--no-null`

🪹 Never generate null fields even for optional fields

N.B: only work with avro and json-schema

#### `--consume`

📥 After producing, directly consume topic (until at least the number of records produced  
are consumed, or 60 seconds).

#### `--delete-topic`

❌ Delete topic and associated schema/subject if applicable before producing data.

#### `--reference REFERENCE`

🖇️ Schema reference: a schema used by the value schema (avro, json-schema or protobuf, the same format as `--value`)

See docs: https://docs.confluent.io/platform/current/schema-registry/fundamentals/serdes-develop/index.html#schema-references

Each reference is registered in the subject named after it, which is also the name of the reference:

- avro: the full name (namespace.name) of the record, enum or fixed, used as a type in the value schema

- json-schema: its $id, used in a $ref of the value schema

- protobuf: the import of the value schema with the same file name (import "address.proto" for address.proto), or

the imports in order for a schema given inline

The value schema is then produced with value.refs (registered with its references by the console producer).

🎓 Tip: you can pass multiple references by specifying `--reference` multiple times. A reference that uses another one  
is registered with it: pass the references in dependency order.

🔥 You can either:

- Set your own schema within single quotes (see examples)

- Use completion to select predefined schemas (predefined-schemas/`<format>`/schema-reference/) or use your own schema

file 🎓 Tip: use `<tab>` completion to trigger fzf completion

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--validate-config VALIDATE-CONFIG`

🔩 Converter configuration parameters to use

See docs: https://docs.confluent.io/platform/current/schema-registry/connect.html#using-kconnect-long-with-sr

🎓 Tip: you can pass multiple parameters by specifying `--validate-config` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Allowed Values: | `scrub.invalid.names=true`, `enhanced.avro.schema.support=true`, `connect.meta.data=false`, `object.additional.properties=false`, `use.optional.for.nonrequired=true`, `ignore.default.for.nullables=true`, `generalized.sum.type.support=true`, `enhanced.protobuf.schema.support=true`, `generate.index.for.unions=false`, `int.for.enums=true`, `optional.for.nullables=true`, `generate.struct.for.nulls=true`, `wrapper.for.nullables=true`, `wrapper.for.raw.primitives=false`

#### `--serializer-property SERIALIZER-PROPERTY`

🧬 Serializer configuration (key=value), passed with `--property` to the avro, json-schema or protobuf console producer

Data contracts: use.latest.with.metadata=application.major.version=2, latest.compatibility.strict=false,  
rule.executors._default_.param.`<name>`=`<value>` (KMS credentials of an ENCRYPT rule)...

🎓 Tip: you can pass multiple parameters by specifying `--serializer-property` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--env ENV`

🌱 Environment variable (NAME=value) of the console producer, e.g. `LOCAL_SECRET`=`<base64 key>` for the local KMS of client-side field level encryption

🎓 Tip: you can pass multiple variables by specifying `--env` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--producer-property PRODUCER-PROPERTY`

🔩 Producer configuration parameters to use

See docs: https://docs.confluent.io/platform/current/installation/configuration/producer-configs.html#cp-config-producer

🎓 Tip: you can pass multiple parameters by specifying `--producer-property` multiple times

Example: `--producer-property` "max.request.size=990485760" `--producer-property` "client.id=myid"

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--bootstrap-server HOST:PORT`

🔌 Bootstrap server of the console producer, instead of the broker of the environment: a proxy, a gateway (Confluent Gateway), a listener of another cluster

The security of that endpoint goes in `--producer-property` (security.protocol, sasl.mechanism, sasl.jaas.config…).  
Only the console producer uses it: the checks before it (topic exists, schema) still use the broker of the  
environment (`--cluster` on mdc), so point it at the cluster behind the endpoint. Not with ccloud.

#### `--record-size RECORD-SIZE`

🏋️ Record size in bytes, eg. 1048576 for 1MB

📢 If size is \> 1Mb, `--producer-property` max.request.size and topic max.message.bytes will be automatically set to support the record size (`--keep-size-limits` to keep them, and reproduce RecordTooLargeException).

Note that `--no-null` will be used when this option is set

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `0`

#### `--keep-size-limits`

🧱 With a `--record-size` above 1Mb, keep the max.request.size of the producer and the max.message.bytes of the topic as they are, instead of raising them: to reproduce RecordTooLargeException (on the producer, or from the broker)

#### `--transactional-id TRANSACTIONAL-ID`

💱 Produce the records in one transaction, with this transactional.id

The records are produced as usual (keys, headers, schemas,  
partitioning) to a hidden staging topic with the same number of  
partitions, then copied byte for byte to the topic in one  
transaction, which is committed, aborted or left open  
(`--transaction`). With the default subject name strategy, the  
schemas are registered under the subjects of the topic.

Useful to reproduce what read_committed consumers do: an open  
transaction holds the last stable offset of its partitions.

Not available on Confluent Cloud, and not with `--nb-messages` -1.

#### `--transaction TRANSACTION`

💱 How the transaction of `--transactional-id` ends: commit  
(default), abort, or open (left open, the coordinator aborts it  
after `--transaction-timeout`)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `commit`
| Allowed Values: | `commit`, `abort`, `open`

#### `--transaction-timeout MS`

⏱️ transaction.timeout.ms of the transactional producer, in ms  
(default 60000): an open transaction is aborted by the coordinator  
after it. At most transaction.max.timeout.ms of the brokers (15  
minutes by default)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `60000`

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash

playground topic produce -t orders --value '{"id": %g}' --rate 100 --duration 10m --background

playground topic produce -t orders --status

playground topic produce -t orders --stop

playground topic produce --tombstone --topic a-topic --key mykey

playground topic produce -t payments --nb-messages 10 --value 'payment-%g' --transactional-id payments-txn --transaction open --transaction-timeout 900000

playground topic produce -t topic-json --nb-messages 10 << 'EOF'
{
    "_meta": {
        "topic": "",
        "key": "",
        "relationships": []
    },
    "nested": {
        "phone": "faker.phone.imei()",
        "website": "faker.internet.domainName()"
    },
    "id": "iteration.index",
    "name": "faker.internet.userName()",
    "email": "faker.internet.exampleEmail()",
    "phone": "faker.phone.imei()",
    "website": "faker.internet.domainName()",
    "city": "faker.location.city()",
    "company": "faker.company.name()"
}
EOF

playground topic produce -t topic-datagen-users --nb-messages 10 << 'EOF'
{
        "namespace": "ksql",
        "name": "users",
        "type": "record",
        "fields": [
                {"name": "registertime", "type": {
                    "type": "long",
                    "arg.properties": {
                        "range": {
                            "min": 1487715775521,
                            "max": 1519273364600
                        }
                    }
                }},
                {"name": "userid", "type": {
                    "type": "string",
                    "arg.properties": {
                        "regex": "User_[1-9]"
                    }
                }},
                {"name": "regionid", "type": {
                    "type": "string",
                    "arg.properties": {
                        "regex": "Region_[1-9]"
                    }
                }},
                {"name": "gender", "type": {
                    "type": "string",
                    "arg.properties": {
                        "options": [
                            "MALE",
                            "FEMALE",
                            "OTHER"
                        ]
                    }
                }}
        ]
}
EOF

playground  topic produce -t topic-datagen-json-schema --nb-messages 1 --value predefined-schemas/datagen/purchase.avro --derive-value-schema-as JSON 

playground topic produce -t customer-avro --nb-messages 10 --value @predefined-schemas/avro/schema-reference/customer.avsc --reference @predefined-schemas/avro/schema-reference/address.avsc --reference @predefined-schemas/avro/schema-reference/email.avsc

playground topic produce -t customer-json-schema --nb-messages 10 --value @predefined-schemas/json-schema/schema-reference/customer.json --reference @predefined-schemas/json-schema/schema-reference/address.json --reference @predefined-schemas/json-schema/schema-reference/email.json

playground topic produce -t customer-protobuf --nb-messages 10 --value @predefined-schemas/protobuf/schema-reference/customer.proto --reference @predefined-schemas/protobuf/schema-reference/address.proto --reference @predefined-schemas/protobuf/schema-reference/email.proto

playground topic produce -t topic-avro --nb-messages 10 << 'EOF'
{
  "fields": [
    {
      "name": "count",
      "type": "long"
    },
    {
      "name": "first_name",
      "type": "string"
    },
    {
      "name": "last_name",
      "type": "string"
    },
    {
      "default": null,
      "name": "address",
      "type": [
        "null",
        "string"
      ]
    },
    {
      "name": "last_sale_date",
      "type": {
        "logicalType": "timestamp-millis",
        "type": "long"
      }
    },
    {
      "name": "last_sale_price",
      "type": {
        "logicalType": "decimal",
        "precision": 15,
        "scale": 2,
        "type": "bytes"
      }
    },
    {
      "name": "last_connection",
      "type": {
        "logicalType": "date",
        "type": "int"
      }
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# avro: values picked from the field names (email, city, uuid, price…)
# "faker": any method of https://fakerjs.dev/api/, with its arguments
playground topic produce -t topic-avro-faker --nb-messages 5 << 'EOF'
{
  "type": "record",
  "name": "Booking",
  "namespace": "com.github.vdesabou",
  "fields": [
    {"name": "booking_id",
     "type": {"type": "string", "logicalType": "uuid"}},
    {"name": "email", "type": "string"},
    {"name": "phone", "type": ["null", "string"], "default": null},
    {"name": "city", "type": "string"},
    {"name": "price", "type": "double"},
    {"name": "status", "type": "string",
     "faker": "helpers.arrayElement(['CONFIRMED', 'CANCELLED'])"},
    {"name": "passengers", "type": "int",
     "faker": "number.int({ min: 1, max: 6 })"},
    {"name": "flight", "type": "string",
     "faker": "airline.flightNumber({ addLeadingZeros: true })"},
    {"name": "airport", "type": "string", "faker": "airline.airport"},
    {"name": "seat", "type": ["null", "string"], "default": null,
     "faker": "airline.seat"},
    {"name": "fare",
     "type": {"type": "bytes", "logicalType": "decimal",
              "precision": 10, "scale": 2},
     "faker": "number.float({ min: 50, max: 2000, fractionDigits: 2 })"},
    {"name": "booked_at",
     "type": {"type": "long", "logicalType": "timestamp-millis"},
     "faker": "date.recent({ days: 60 })"},
    {"name": "comment", "type": "string", "faker": "hacker.phrase"}
  ]
}
EOF

playground topic produce -t topic-json-schema --nb-messages 3 << 'EOF'
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "additionalProperties": false,
  "$id": "http://lh.test/Customer.schema.json",
  "title": "Customer",
  "description": "Customer description",
  "type": "object",
  "properties": {
    "name": {
      "description": "Customer name",
      "type": "string",
      "maxLength": 25
    },
    "surname": {
      "description": "Customer surname",
      "type": "string",
      "minLength": 2
    },
    "email": {
      "description": "Email",
      "type": "string",
      "pattern": "^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\\.[a-zA-Z0-9-.]+$"
    }
  },
  "required": [
    "name",
    "surname"
  ]
}
EOF


playground topic produce -t topic-proto --nb-messages 1 << 'EOF'
syntax = "proto3";

package com.github.vdesabou;

message Customer {
    int64 count = 1;
    string first_name = 2;
    string last_name = 3;
    string address = 4;
}
EOF

# json schema: formats, bounds, oneOf, if / then / else, dependencies, $ref, uniqueItems, faker attribute…
playground topic produce -t topic-json-schema-complex --nb-messages 10 --value @predefined-schemas/json-schema/complex.json

# protobuf: enum, nested messages, map, oneof, Timestamp, google.type.Date, decimal…
playground topic produce -t topic-proto-complex --nb-messages 10 --value @predefined-schemas/protobuf/complex.proto

# proto2 (or no syntax line) is detected too
playground topic produce -t topic-proto2 --nb-messages 3 << 'EOF'
syntax = "proto2";

message Payment {
    required string id = 1;
    required double amount = 2;
    optional string currency = 3;
}
EOF

playground topic produce -t topic-jsql --nb-messages 10 << 'EOF'
CREATE TABLE "notused"."notused" (
    "id" int PRIMARY KEY COMMENT 'faker.number.int({ min: 1, max: 1000000 })',
    "name" varchar COMMENT 'faker.internet.userName()',
    "merchant_id" int NOT NULL COMMENT 'faker.number.int()',
    "price" int COMMENT 'faker.number.int()',
    "status" int COMMENT 'faker.datatype.boolean()',
    "created_at" datetime COMMENT 'faker.date.past().toISOString()'
);
EOF

playground topic produce -t topic-json --nb-messages 1 --producer-property "max.request.size=990485760" < bigjson.json

playground topic produce -t topic-string --nb-messages 5000 << 'EOF'
Ad et ut pariatur officia eos.
Nesciunt fugit nam libero ut qui itaque sed earum at itaque nesciunt eveniet atque.
Quidem libero quis quod et illum excepturi voluptas et in perspiciatis iusto neque.
Quibusdam commodi explicabo dolores molestiae qui delectus dolorum fugiat molestiae natus assumenda omnis expedita.
Et sunt aut architecto suscipit fugiat qui voluptate iure vel doloremque eum culpa.
Qui enim facilis eos similique aperiam totam eius et at dolor dolores.
Ut sunt quia qui quia consectetur aut reiciendis.
Modi adipisci iusto aut voluptatem dolores laudantium.
Sequi sint quia quibusdam molestias minus et aliquid voluptatum aliquam.
Rerum aut amet quo possimus nihil velit quisquam ut cumque.
Pariatur ad officiis voluptatibus quia vel corporis ea fugit adipisci porro.
EOF

# key and headers
# mykey1 %g can also be used
playground topic produce -t topic-json-multiple-lines --nb-messages 10 --key "mykey1" --headers "header1:value1,header2:value2" << 'EOF'
{"u_name": "scissors", "u_price": 2.75, "u_quantity": 3}
{"u_name": "tape", "u_price": 0.99, "u_quantity": 10}
{"u_name": "notebooks", "u_price": 1.99, "u_quantity": 5}
EOF

# avro key
playground topic produce -t topic-avro-with-key --nb-messages 10 --key '
{
  "fields": [
    {
      "name": "id",
      "type": "long"
    }
  ],
  "name": "Key",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
' << 'EOF'
{
  "fields": [
    {
      "doc": "count",
      "name": "count",
      "type": "long"
    },
    {
      "doc": "First Name of Customer",
      "name": "first_name",
      "type": "string"
    },
    {
      "doc": "Last Name of Customer",
      "name": "last_name",
      "type": "string"
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# tombstone
playground topic produce -t topic-json-multiple-lines --tombstone --key "mykey1"

# input file
playground topic produce -t topic-avro-example3 < avro-schema.avsc

# record-size
playground topic produce -t topic-avro-example-big-size --nb-messages 3 --record-size 10000000 << 'EOF'
{
  "fields": [
    {
      "doc": "count",
      "name": "count",
      "type": "long"
    },
    {
      "doc": "First Name of Customer",
      "name": "first_name",
      "type": "string"
    },
    {
      "doc": "Last Name of Customer",
      "name": "last_name",
      "type": "string"
    },
    {
      "doc": "Address of Customer",
      "name": "address",
      "type": "string"
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# validate
playground topic produce -t topic-json-schema-validate --nb-messages 3 --validate << 'EOF'
{
  "$schema": "http://json-schema.org/draft-07/schema#",
  "additionalProperties": false,
  "$id": "http://lh.test/Customer.schema.json",
  "title": "Customer",
  "description": "Customer description",
  "type": "object",
  "properties": {
    "name": {
      "description": "Customer name",
      "type": "string",
      "maxLength": 25
    },
    "surname": {
      "description": "Customer surname",
      "type": "string",
      "minLength": 2
    },
    "email": {
      "description": "Email",
      "type": "string",
      "pattern": "^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\\.[a-zA-Z0-9-.]+$"
    },
    "holiday": {
      "oneOf": [
        {
          "title": "Not included",
          "type": "null"
        },
        {}
      ]
    },
    "f2": {}
  },
  "required": [
    "name",
    "surname"
  ]
}
EOF

#  --value-subject-name-strategy
playground topic produce -t topic-avro-example-value-subject-name-strategy --nb-messages 10 --value-subject-name-strategy TopicRecordNameStrategy << 'EOF'
{
  "fields": [
    {
      "doc": "count",
      "name": "count",
      "type": "long"
    },
    {
      "doc": "First Name of Customer",
      "name": "first_name",
      "type": "string"
    },
    {
      "doc": "Last Name of Customer",
      "name": "last_name",
      "type": "string"
    },
    {
      "doc": "Address of Customer",
      "name": "address",
      "type": "string"
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# --generate-only
playground topic produce -t topic-avro-example-forced-value --nb-messages 10  --generate-only << 'EOF'
{
  "fields": [
    {
      "doc": "count",
      "name": "count",
      "type": "long"
    },
    {
      "doc": "First Name of Customer",
      "name": "first_name",
      "type": "string"
    },
    {
      "doc": "Last Name of Customer",
      "name": "last_name",
      "type": "string"
    },
    {
      "doc": "Address of Customer",
      "name": "address",
      "type": "string"
    },
    {
      "name": "createdDate",
      "type": {
        "logicalType": "timestamp-millis",
        "type": "long"
      }
    },
    {
      "default": null,
      "name": "warranty_expiration",
      "type": [
        "null",
        {
          "logicalType": "date",
          "type": "int"
        }
      ]
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# --forced-value
playground topic produce -t topic-avro-example-forced-value --nb-messages 1 --forced-value '{"count":4,"first_name":"Vincent","last_name":"de Saboulin","address":"xxx","createdDate":1697852606000,"warranty_expiration":{"int":19653}}' << 'EOF'
{
  "fields": [
    {
      "doc": "count",
      "name": "count",
      "type": "long"
    },
    {
      "doc": "First Name of Customer",
      "name": "first_name",
      "type": "string"
    },
    {
      "doc": "Last Name of Customer",
      "name": "last_name",
      "type": "string"
    },
    {
      "doc": "Address of Customer",
      "name": "address",
      "type": "string"
    },
    {
      "name": "createdDate",
      "type": {
        "logicalType": "timestamp-millis",
        "type": "long"
      }
    },
    {
      "default": null,
      "name": "warranty_expiration",
      "type": [
        "null",
        {
          "logicalType": "date",
          "type": "int"
        }
      ]
    }
  ],
  "name": "Customer",
  "namespace": "com.github.vdesabou",
  "type": "record"
}
EOF

# --derive-value-schema-as
playground topic produce --topic tocpic --derive-value-schema-as PROTOBUF --derive-key-schema-as PROTOBUF --key '{"id": "1"}' << 'EOF'
{"name": "Foo", "Age": {"int": 12}}
EOF

```

## Example output

```text
$ playground topic produce -t lab-steady --value '{"id": %g}' --rate 20 --duration 10m --background
12:12:35 ℹ️ 🌙 producing in the background to topic lab-steady (pid 51746, id lab-steady-20261120-121235-51091)
12:12:35 ℹ️    📄 log:     tail -f /tmp/playground-topic-produce/lab-steady-20261120-121235-51091.log
12:12:35 ℹ️    🔎 status:  playground topic produce --topic lab-steady --status
12:12:35 ℹ️    🛑 stop:    playground topic produce --topic lab-steady --stop
```

```text
$ playground topic produce -t lab-steady --status
12:12:46 ℹ️ 🌙 lab-steady-20261120-121235-51091: 🟢 running, 205 records sent, rate 20/s, since 2026-11-20 12:12:35, for 10m
12:12:46 ℹ️    📄 log: /tmp/playground-topic-produce/lab-steady-20261120-121235-51091.log
```

```text
$ playground topic produce -t lab-steady --stop
12:12:49 ℹ️ 🛑 stopping background producer lab-steady-20261120-121235-51091 (pid 51746)
12:12:51 ℹ️ ✅ lab-steady-20261120-121235-51091: 📤 produced 308 records to topic lab-steady (stopped with --stop), took: 0min 17sec
```


