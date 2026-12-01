# playground consumer-group consume

📥 Run a member of a consumer group

Wraps kafka-console-consumer `--group` and prints the partition and the  
offset of each record. `--group-protocol` picks the rebalance protocol of  
the member: classic (the default of the Java client in CP 8.x) or  
consumer (KIP-848: the broker computes the assignment, incremental,  
no stop-the-world rebalance). A group has one type: a classic member  
cannot join a consumer group and the other way round, unless the  
group is empty.

The member stops after `--max-messages` records, or after `--timeout`  
seconds without a record. Its offsets are committed (auto commit).

🎓 Tip: run several of them in the background (&) and add or stop one  
to see a rebalance: 'playground consumer-group describe `--group` `<g>`  
`--members` `--verbose`' shows the member epochs of a consumer group.

## Usage

```bash
playground consumer-group consume [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--group, -g GROUP`

👥 Consumer group name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--group-protocol PROTOCOL`

🧬 Rebalance protocol of the member (group.protocol): classic or consumer (KIP-848). Default: the default of the client (classic in CP 8.x)

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `classic`, `consumer`

#### `--from-beginning`

⏮️ Start from the earliest offset when the group has no committed offset

#### `--max-messages NB`

🔢 Stop after this number of records

#### `--timeout SECONDS`

⏱️ Stop after this number of seconds without a record (default is 30)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `30`

#### `--consumer-property PROPERTY`

🔩 Consumer property (key=value), e.g. client.id=member-1 or group.remote.assignor=range

🎓 Tip: you can pass multiple properties by specifying `--consumer-property` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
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
playground consumer-group consume --topic orders --group orders-app --group-protocol consumer --from-beginning
```

```bash
playground consumer-group consume --topic orders --group orders-app --group-protocol consumer --consumer-property client.id=member-1 --timeout 120 &
```

```bash
playground consumer-group consume --topic orders --group legacy-app --group-protocol classic --timeout 60
```


