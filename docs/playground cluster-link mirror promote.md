# playground cluster-link mirror promote

⬆️ Promote mirror topics: wait until they caught up with the source, then make them writable (planned migration)

## Usage

```bash
playground cluster-link mirror promote [OPTIONS]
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
playground cluster-link mirror promote --cluster europe --topic demo
```


