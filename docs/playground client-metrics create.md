# playground client-metrics create

🆕 Create or update a client metrics subscription

Wraps kafka-client-metrics `--alter`: the subscription is created, or  
updated when it exists. The clients get it on their next  
GetTelemetrySubscriptions request (at most one push interval later).

## Usage

```bash
playground client-metrics create [OPTIONS]
```

## Options

#### `--name NAME`

📡 Subscription name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--metric METRIC`

📏 Metric name prefix to collect, e.g. org.apache.kafka.producer. (repeatable; '\*' for every metric)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes
| Repeatable:     |  ✓ Yes

#### `--interval-ms INTERVAL`

⏱️ Push interval in milliseconds (default is 60000)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `60000`

#### `--match SELECTOR`

🎯 Only the clients matching this selector (repeatable, key=value with a regular expression as value):  
client_id, client_instance_id, client_software_name, client_software_version, client_source_address,  
client_source_port. Without it, every client matches

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash
playground client-metrics create --name producers --metric org.apache.kafka.producer. --interval-ms 5000 --match client_id=my-producer
```

```bash
playground client-metrics create --name all --metric '*' --interval-ms 60000
```


