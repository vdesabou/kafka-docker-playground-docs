# playground cluster-link config set

✏️ Set configs on a cluster link

`--config` for simple values, `--config-file` (a local properties file)  
for a value with a comma, such as consumer.offset.group.filters.

## Usage

```bash
playground cluster-link config set [OPTIONS]
```

## Options

#### `--link, -l LINK`

🔗 Cluster link name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--config CONFIG`

🔩 Link config (key=value), e.g. bootstrap.servers=broker-us:9092 or link.mode=BIDIRECTIONAL

🎓 Tip: you can pass multiple configs by specifying `--config` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--config-file FILE`

📄 Local properties file with link configs (one key=value per line)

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
playground cluster-link config set --cluster europe --link demo-link --config consumer.offset.sync.ms=3000
```

```bash
playground cluster-link config set --cluster europe --link demo-link --config-file new-filters.properties
```


