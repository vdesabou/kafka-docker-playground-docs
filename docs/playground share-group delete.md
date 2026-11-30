# playground share-group delete

🗑️ Delete a share group, or its offsets for one topic

Wraps kafka-share-groups `--delete`. With `--topic`, only the offsets of  
that topic are deleted (`--delete-offsets`). The group must have no  
active member.

## Usage

```bash
playground share-group delete [OPTIONS]
```

## Options

#### `--group, -g GROUP`

📬 Share group name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--topic, -t TOPIC`

🗳 Only delete the offsets of this topic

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
playground share-group delete --group orders-workers
```

```bash
playground share-group delete --group orders-workers --topic orders
```


