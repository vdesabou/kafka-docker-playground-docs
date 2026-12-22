# playground connector effective-config

🎛️ The client configs the connector's tasks really use, and where each value comes from

'show-config' prints the connector config. The producers, consumers  
and admin clients that Connect creates for the tasks get their settings  
from several layers, and the only place where the final values are  
visible is the block each Kafka client logs when it starts  
(ProducerConfig values:, ConsumerConfig values:, AdminClientConfig  
values:). This command finds those blocks for the clients of a  
connector, keeps the last one of each client, and labels where every  
value comes from, following the Connect runtime (Worker.java):

producer / consumer: values set by Connect (acks=all,  
enable.auto.commit=false...), then worker producer.\* / consumer.\*, then  
connector producer.override.\* / consumer.override.\*. The top-level  
settings of the worker are not inherited (bootstrap.servers excepted).

admin client: values set by Connect, then every top-level worker  
setting, then worker admin.\*, then connector admin.override.\*.

Clients listed: task producer (source), task consumer (sink), task  
admin client, dead letter queue producer and admin client, connector  
level clients, and the clients the connector code creates under its log  
context (license manager, schema history...).

Findings: 🔴 a security setting (security.protocol, sasl.\*, ssl.\*) set  
at the top level of the worker but not under producer. / consumer.,  
so the task clients don't use it (the admin client does, so topic  
creation works and the task fails); 🟠 a value that differs from what  
the worker or the connector sets now (changed after the task started:  
restart the task); 🟡 tasks of one connector running with different  
values; 🔁 keys that changed since the previous start of a client.

By default only the values set by the worker or a connector override  
are listed: `--key` to pick keys (regex), `--all` for every key.

🗂️ Live: reads the logs of the connect containers (cfk: the connect  
pods), the worker properties file and the connector configs. Offline:  
`--log-file` on a customer log (or a folder of logs), with  
`--worker-config` and `--connector-config` when the bundle has them.  
Without a worker file, the top-level worker settings come from the  
DistributedConfig values: block of the log.

☁️ Fully managed: not supported (the logs of the workers are not available)

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-connector-troubleshooting

## Usage

```bash
playground connector effective-config [OPTIONS]
```

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--connector, -c CONNECTOR`

🔗 Connector name (all the connectors found in the logs when not set)

#### `--client CLIENT`

🧩 Kind of client: producer (source tasks), consumer (sink tasks), admin, dlq (dead letter queue producer and admin), other (created by the connector code)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `all`
| Allowed Values: | `all`, `producer`, `consumer`, `admin`, `dlq`, `other`

#### `--task TASK`

🔢 Task number (0, 1...), or worker for the connector level clients

#### `--key, -k KEY`

🔑 Only these keys (regular expression, can be repeated): max.poll, security.protocol|sasl

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--all`

📜 Every key of the client config, the client defaults included

#### `--log-file LOG-FILE`

📄 Read this worker log (or every log of this folder, .gz included) instead of the running connect containers. Can be repeated

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--worker-config WORKER-CONFIG`

⚙️ Worker properties file (connect-distributed.properties) of the customer, to label worker producer.\* / consumer.\* / admin.\* values

#### `--connector-config CONNECTOR-CONFIG`

🧾 Connector config of the customer (json, CFK / Strimzi custom resource, terraform, .properties), to label the \*.override.\* values. Its name, or `--connector`, tells which connector it is

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground connector effective-config --connector jdbc-sink
```

```bash
playground connector effective-config --connector jdbc-sink --key 'max.poll|session.timeout'
```

```bash
playground connector effective-config --client consumer --task 0 --all
```

```bash
playground connector effective-config --log-file ~/bundle/connect.log --worker-config ~/bundle/connect-distributed.properties --connector-config ~/bundle/jdbc-sink.json
```

```bash
playground connector effective-config --connector jdbc-sink --json
```

## Example output

```text
$ playground connector effective-config --log-file connect.log --connector jdbc-sink (a worker with security.protocol=SASL_PLAINTEXT at the top level only)
🔌 jdbc-sink task 0: consumer  client.id=connector-consumer-jdbc-sink-0
   logged 2026-12-22 10:05:00,000 in connect.log:59, 2 blocks (latest shown)
   🔁 changed since the previous start: max.poll.records 100 → 200
   (nothing set by the worker or a connector override: Connect and client defaults; --all to list them)

🔌 jdbc-sink task 0: dead letter queue admin client  client.id=connector-dlq-adminclient-jdbc-sink-0
   logged 2026-12-22 10:01:00,300 in connect.log:44
   sasl.mechanism     PLAIN           worker sasl.mechanism (top level, inherited by the admin clients)
   security.protocol  SASL_PLAINTEXT  worker security.protocol (top level, inherited by the admin clients)

🔎 Findings
  🔴 HIGH jdbc-sink: the worker sets security.protocol=SASL_PLAINTEXT at the top level, but the consumer of tasks 0, 1 uses PLAINTEXT: top-level worker settings are not inherited by the connector producers and consumers. Set consumer.security.protocol in the worker, or consumer.override.security.protocol in the connector
  🟡 LOW jdbc-sink: the tasks run their consumer with different max.poll.records: task 0=200, task 1=500
```


