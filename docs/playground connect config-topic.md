# playground connect config-topic

📜 Decode the config topic of the Connect cluster, record by record

Every record of config.storage.topic with its offset and time:  
connector configs (created, changed keys with the secrets masked,  
deleted), task configs, the commits that apply them, target states  
(PAUSED, STOPPED), session key rotations and the cluster-wide logger  
levels (KIP-976), followed by the anomalies:

a connector deleted then created again (the config came back: a  
script, a GitOps tool or CFK wrote it back)

task configs written without a commit after them: an incomplete set  
that Connect does not apply, the tasks keep their previous configs

`playground connector history` gives the timeline of one connector  
(with its status changes); this is the raw view of the whole topic.

## Usage

```bash
playground connect config-topic [OPTIONS]
```

## Dependencies

#### *python3*

visit https://www.python.org/downloads/ to install

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--connector, -c CONNECTOR`

🔗 Only the records of this connector

#### `--config-topic CONFIG_TOPIC`

🗂️ Config topic of the connect cluster (default: config.storage.topic of the worker, connect-configs)

#### `--limit LIMIT`

🔢 Show the last `<limit>` records (0: all)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `50`

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground connect config-topic
```

```bash
playground connect config-topic --connector filestream-sink
```

```bash
playground connect config-topic --limit 0 --json | jq '.anomalies'
```


