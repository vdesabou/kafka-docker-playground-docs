# playground cluster-link create

🆕 Create a cluster link

Wraps kafka-cluster-links `--create`. Pass the link configs with  
`--config` key=value (repeatable) or `--config-file` (a local properties  
file, needed for a value with a comma). The JSON filters are local  
files too.

Destination-initiated link (the default): on the destination, with  
bootstrap.servers of the source. Bidirectional link: the same name and  
link.mode=BIDIRECTIONAL on both clusters. Source-initiated link: first  
link.mode=DESTINATION,connection.mode=INBOUND on the destination with  
the id of the source (`--source-cluster` or `--cluster-id`), then  
link.mode=SOURCE,connection.mode=OUTBOUND,bootstrap.servers=`<destination>`  
on the source with the id of the destination.

## Usage

```bash
playground cluster-link create [OPTIONS]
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

#### `--cluster-id ID`

🆔 Cluster id of the linked cluster (source-initiated links)

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--source-cluster`

#### `--source-cluster CLUSTER`

🌍 Linked cluster of an mdc-\* environment (us or europe): its cluster id is found for you and passed as `--cluster-id`

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`
| Conflicts With: | `--cluster-id`

#### `--consumer-group-filters-json-file FILE`

👥 Local JSON file with the consumer groups whose offsets are synced (consumer.offset.sync.enable=true)

#### `--topic-filters-json-file FILE`

🗳 Local JSON file with the topics to mirror automatically (auto.create.mirror.topics.enable=true)

#### `--acl-filters-json-file FILE`

🔐 Local JSON file with the ACLs to sync (acl.sync.enable=true)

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
playground cluster-link create --cluster europe --link demo-link --config bootstrap.servers=broker-us:9092
```

```bash
playground cluster-link create --cluster europe --link demo-link --config bootstrap.servers=broker-us:9092 --config consumer.offset.sync.enable=true --consumer-group-filters-json-file consumer.offset.sync.json
```

```bash
playground cluster-link create --cluster us --link bidirectional-link --config link.mode=BIDIRECTIONAL --config bootstrap.servers=broker-europe:9092 --config cluster.link.prefix=europe.
```

```bash
playground cluster-link create --cluster europe --link si-link --config link.mode=DESTINATION --config connection.mode=INBOUND --source-cluster us
```

```bash
playground cluster-link create --cluster us --link si-link --config link.mode=SOURCE --config connection.mode=OUTBOUND --config bootstrap.servers=broker-europe:9092 --source-cluster europe
```


