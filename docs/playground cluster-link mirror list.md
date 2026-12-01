# playground cluster-link mirror list

📋 List mirror topics

## Usage

```bash
playground cluster-link mirror list [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Only the mirror topics of this cluster link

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
playground cluster-link mirror list --cluster europe
```

```bash
playground cluster-link mirror list --cluster europe --link demo-link
```


