# playground share-group consume

📥 Consume a topic with a share consumer

Wraps kafka-console-share-consumer and prints the offset, the  
delivery count and the value of each record. By default every record  
is accepted (acknowledged). `--release` gives it back, so it is  
delivered again (to this consumer or another one) until  
share.delivery.count.limit, like an application that fails to process  
it. `--reject` never delivers it again, and sends it to the dead-letter  
queue of the group if one is set.

The consumer stops after `--max-messages` records, or after `--timeout`  
seconds without a record. It prints a summary line: 'Processed a total  
of N messages'.

🎓 Tip: run several of them in the background (&) to see the records  
of a single partition shared between consumers.

## Usage

```bash
playground share-group consume [OPTIONS]
```

## Options

#### `--topic, -t TOPIC`

🗳 Topic name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--group, -g GROUP`

📬 Share group name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--release`

🔁 Release every record: it is delivered again, up to share.delivery.count.limit

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--reject`

#### `--reject`

🚫 Reject every record: it is never delivered again (dead-letter queue of the group, if set)

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--release`

#### `--max-messages NB`

🔢 Stop after this number of records

#### `--timeout SECONDS`

⏱️ Stop after this number of seconds without a record (default is 30)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `30`

#### `--consumer-property PROPERTY`

🔩 Share consumer property (key=value), e.g. share.acquire.mode=record_limit or max.poll.records=1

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
playground share-group consume --topic orders --group orders-workers
```

```bash
playground share-group consume --topic orders --group orders-workers --consumer-property share.acquire.mode=record_limit --consumer-property max.poll.records=1 &
```

```bash
playground share-group consume --topic payments --group payments-workers --release --timeout 15
```

## Example output

```text
$ playground share-group consume --topic payments --group payments-workers --release --timeout 15
12:29:50 ℹ️ 📥 Share consumer of group payments-workers on topic payments, releasing every record, stops after 15 seconds without a record
Offset:0	Delivery:1	payment-1
Offset:0	Delivery:2	payment-1
Offset:0	Delivery:3	payment-1
Processed a total of 3 messages
```


