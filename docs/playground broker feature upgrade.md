# playground broker feature upgrade

⬆️ Finalize a higher level of a feature (kafka-features upgrade)

## Usage

```bash
playground broker feature upgrade [OPTIONS]
```

## Options

#### `--feature, -f FEATURE`

🏷️ Feature and level, name=level (e.g. eligible.leader.replicas.version=1)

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
playground broker feature upgrade --feature eligible.leader.replicas.version=1
```


