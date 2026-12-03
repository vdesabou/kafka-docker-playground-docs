# playground consumer-group list

👥 List consumer groups

## Usage

```bash
playground consumer-group list [OPTIONS]
```

## Options

#### `--state`

🚦 Also display the state of each group (Stable, Empty, PreparingRebalance...)

#### `--type`

🧬 Also display the type of each group: classic (classic rebalance protocol), consumer (KIP-848 consumer rebalance protocol) or streams (KIP-1071, Kafka Streams with group.protocol=streams, from kafka-streams-groups: kafka-consumer-groups does not list them)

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
playground consumer-group list
```

```bash
playground consumer-group list --state
```

```bash
playground consumer-group list --type
```

## Example output

```text
$ playground consumer-group list
17:22:17 ℹ️ 👥 Listing consumer groups
connect-filestream-sink
```


