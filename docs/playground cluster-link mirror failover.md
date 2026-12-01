# playground cluster-link mirror failover

🚨 Fail over mirror topics: make them writable right away, without waiting for the source (disaster recovery)

## Usage

```bash
playground cluster-link mirror failover [OPTIONS]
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
playground cluster-link mirror failover --cluster europe --topic demo
```


