# playground broker feature get

🔎 Finalized and supported levels of the features

## Usage

```bash
playground broker feature get [OPTIONS]
```

## Options

#### `--feature, -f FEATURE`

🏷️ Feature name (e.g. eligible.leader.replicas.version), default: all the features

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
playground broker feature get
```

```bash
playground broker feature get --feature eligible.leader.replicas.version
```


