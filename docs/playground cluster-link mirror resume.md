# playground cluster-link mirror resume

▶️ Resume the replication of paused mirror topics

## Usage

```bash
playground cluster-link mirror resume [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🪞 Mirror topic(s), comma separated

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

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
playground cluster-link mirror resume --cluster europe --topic demo
```


