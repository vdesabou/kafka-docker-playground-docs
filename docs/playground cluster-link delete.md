# playground cluster-link delete

🗑️ Delete a cluster link

Wraps kafka-cluster-links `--delete`. A link with mirror topics is  
refused: promote, fail over or delete them first, or use `--force`.

## Usage

```bash
playground cluster-link delete [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Cluster link name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--force`

☢️ Delete the link even if it still has mirror topics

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
playground cluster-link delete --cluster europe --link demo-link
```


