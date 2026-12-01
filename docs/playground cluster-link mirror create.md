# playground cluster-link mirror create

🆕 Create a mirror topic

With a link that has a cluster.link.prefix, the mirror topic name  
starts with the prefix and `--source-topic` is required.

## Usage

```bash
playground cluster-link mirror create [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Cluster link name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--mirror-topic, -t TOPIC`

🪞 Mirror topic name (the name of the source topic, or prefix + source topic)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--source-topic TOPIC`

🗳 Source topic name (required with a cluster.link.prefix)

#### `--replication-factor NB`

🔢 Replication factor of the mirror topic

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
playground cluster-link mirror create --cluster europe --link demo-link --mirror-topic demo
```

```bash
playground cluster-link mirror create --cluster europe --link bidirectional-link --mirror-topic us.orders --source-topic orders
```


