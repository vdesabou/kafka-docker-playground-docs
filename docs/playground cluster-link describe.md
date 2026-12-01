# playground cluster-link describe

🔬 Describe a cluster link (configs and state)

## Usage

```bash
playground cluster-link describe [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Cluster link name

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
playground cluster-link describe --cluster europe --link demo-link
```


