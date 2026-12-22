# playground analyze config

🧪 Best-practice warnings on Kafka .properties files: Connect worker, broker / KRaft controller, producer, consumer

'connector lint' checks connector configs. This command checks the  
other files of a support bundle: settings that fail at startup, lose  
records, or are silently ignored. The type of each file is detected  
(`--type` to force it), and several worker files of one Connect cluster  
are compared with each other.

Connect worker: security settings at the top level only (the producers  
and consumers of the tasks only read producer.\* / consumer.\*, the  
admin clients inherit the top level: topic creation works and the  
tasks connect in PLAINTEXT), producer.\* / consumer.\* security without  
the top level (the worker itself in PLAINTEXT), missing required keys,  
one topic used for two internal topics, replication factors above the  
number of brokers or of 1, \*.override.\* keys (a connector setting,  
ignored by the worker), an Avro / Protobuf / JSON Schema converter  
without schema.registry.url, connect.protocol=eager. Across workers of  
one group: different internal topics, converters, override policy,  
plugin.path or config providers, and two groups sharing a config topic.

Broker / KRaft controller: node.id, quorum and controller listener  
missing, a controller listener on a broker-only node, listeners  
without a security protocol, advertised.listeners with 0.0.0.0 or  
localhost, inter.broker.listener.name not in listeners,  
min.insync.replicas equal to or above the replication factor, internal  
topics with a replication factor of 1 or above the number of brokers,  
log.dirs not set, an authorizer without super.users,  
unclean.leader.election.enable, ZooKeeper mode.

Producer / consumer (the checks the Kafka 4.1 clients do at startup):  
enable.idempotence=true with acks not all or retries=0,  
max.in.flight.requests.per.connection above 5, transactional.id  
without idempotence, delivery.timeout.ms below linger.ms +  
request.timeout.ms, session.timeout.ms / heartbeat.interval.ms /  
partition.assignment.strategy with group.protocol=consumer, acks 0 or  
1, heartbeat.interval.ms against session.timeout.ms,  
max.poll.interval.ms below 60 s.

Every file: SASL without sasl.jaas.config, a login module that does not  
match sasl.mechanism, ${provider:...} references without  
config.providers, keys defined twice, an empty  
ssl.endpoint.identification.algorithm, Confluent Cloud without  
`SASL_SSL`, passwords in clear text.

Severity: 🔴 HIGH (fails), 🟠 MEDIUM (loses records or misbehaves),  
🟡 LOW (risky), 🔵 INFO (a note, does not count). Exits with 1 when there  
is at least one warning. Text or `--json`, no HTML report.

🐳 With `--container`, it reads the properties file the Confluent images  
write from their environment variables (connect, broker, controller;  
cfk: the pods), and the number of brokers of the running environment.

🧪 With `--sample`, it lints the samples shipped in tools/config-lint/samples.

## Usage

```bash
playground analyze config [OPTIONS]
```

## Dependencies

#### *python3*

visit https://www.python.org/downloads/ to install

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--file, -f FILE`

📄 A .properties file, or a folder (every .properties inside, logging and JAAS files excluded, the files that are not a Kafka config are skipped). Can be repeated: several worker files of one cluster are compared

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--container, -c CONTAINER`

🐳 Lint the properties file of this running container (connect, broker, controller...). Can be repeated

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--sample, -s`

🧪 Lint the samples of tools/config-lint/samples (a worker, a broker, a producer)

#### `--type TYPE`

🏷️ Type of the file(s), when the detection is wrong (default: detected from the keys and the file name)

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `worker`, `broker`, `producer`, `consumer`, `client`

#### `--brokers BROKERS`

🔢 Number of brokers of the target cluster (the customer's), to check the replication factors

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground analyze config --file ~/bundle/connect-distributed.properties --brokers 3
```

```bash
playground analyze config --file ~/bundle/
```

```bash
playground analyze config --container connect --container broker
```

```bash
playground analyze config --sample
```

```bash
playground analyze config --file producer.properties --json
```

## Example output

```text
$ playground analyze config --file connect-distributed.properties (a worker with SASL_SSL at the top level only)
🧪 connect-distributed.properties (Connect worker, distributed, 18 keys)
🔴 HIGH   producer.security.protocol
          why: the worker sets security.protocol=SASL_SSL at the top level, but the source task producers only read producer.*: they connect in PLAINTEXT (the admin clients inherit the top level, so topic creation works and the tasks fail)
          fix: copy the security settings with the producer. prefix: producer.sasl.jaas.config, producer.sasl.mechanism, producer.security.protocol
🔴 HIGH   consumer.security.protocol
          why: the worker sets security.protocol=SASL_SSL at the top level, but the sink task consumers only read consumer.*: they connect in PLAINTEXT (the admin clients inherit the top level, so topic creation works and the tasks fail)
          fix: copy the security settings with the consumer. prefix: consumer.sasl.jaas.config, consumer.sasl.mechanism, consumer.security.protocol
🟠 MEDIUM consumer.override.max.poll.records = 10
          why: consumer.override.* is a connector setting: the worker ignores it
          fix: in the worker, use consumer.max.poll.records; in a connector config, keep consumer.override.max.poll.records
❌ 3 warning(s), 0 note(s)
```


