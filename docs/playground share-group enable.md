# playground share-group enable

🔓 Enable share groups on the cluster

Finalizes the share.version feature with kafka-features upgrade.  
Share groups are enabled by default from CP 8.4, CP 8.2 and 8.3  
need share.version=1. Dead-letter queues for share groups (KIP-1191,  
CP 8.4) need share.version=2: use `--dlq`.

## Usage

```bash
playground share-group enable [OPTIONS]
```

## Options

#### `--dlq`

☠️ Finalize share.version=2, needed for the dead-letter queues of share groups (CP 8.4 or later)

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
playground share-group enable
```

```bash
playground share-group enable --dlq
```


