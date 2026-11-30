# playground share-group reset-offsets

⏪ Reset the start offset of a share group

Wraps kafka-share-groups `--reset-offsets`: set exactly one of  
`--to-earliest`, `--to-latest` or `--to-datetime`. All the topics of the  
group are reset, unless `--topic` is set. The group must have no active  
member. Use `--dry-run` to only see the new offsets.

## Usage

```bash
playground share-group reset-offsets [OPTIONS]
```

## Options

#### `--group, -g GROUP`

📬 Share group name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--topic, -t TOPIC`

🗳 Topic to reset

ℹ️ If not set, all the topics of the group are reset

#### `--to-earliest`

⏮️ Reset to the earliest offset

#### `--to-latest`

⏭️ Reset to the latest offset (skip everything that is in the topic)

#### `--to-datetime DATETIME`

📅 Reset to the first offset at or after this date (YYYY-MM-DDTHH:mm:SS.sss, e.g. 2026-10-20T08:00:00.000)

#### `--dry-run`

🧪 Only display the new offsets, do not change them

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
playground share-group reset-offsets --group orders-workers --to-earliest
```

```bash
playground share-group reset-offsets --group orders-workers --topic orders --to-latest --dry-run
```


