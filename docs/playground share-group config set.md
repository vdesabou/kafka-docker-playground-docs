# playground share-group config set

✏️ Set a config on a share group

## Usage

```bash
playground share-group config set [OPTIONS]
```

## Options

#### `--group, -g GROUP`

📬 Share group name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--config CONFIG`

🔩 Config to set (key=value)

🎓 Tip: you can set multiple configs by specifying `--config` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes
| Repeatable:     |  ✓ Yes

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
playground share-group config set --group orders-workers --config share.auto.offset.reset=earliest
```

```bash
playground share-group config set --group payments-workers --config share.delivery.count.limit=3 --config errors.deadletterqueue.topic.name=dlq.payments
```


