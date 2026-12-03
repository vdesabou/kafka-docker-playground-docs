# playground streams group

👥 Describe the streams group of a Kafka Streams application (KIP-1071)

With group.protocol=streams (the streams rebalance protocol, Kafka  
Streams 4.2 and CP 8.2 or later), the broker assigns the tasks: the  
group of the application (group id = application.id) is a streams  
group. kafka-consumer-groups does not list it (`--list` `--type`) and  
refuses to describe it ("Group ... is not a consumer group"): this  
command wraps kafka-streams-groups `--describe` instead.

Prints the state of the group (coordinator, assignor, state, number  
of members), the members with their process, client id and task  
assignment (ACTIVE: `<subtopology>`:[`<partitions>`]; STANDBY: ...), and  
the lag of each input and repartition topic partition.

`--verbose-members` adds the member epoch, the target assignment and  
the topology epoch of each member (a member whose assignment is not  
its target yet is still reconciling).

## Usage

```bash
playground streams group [OPTIONS]
```

## Options

#### `--application-id, -a APPLICATION_ID`

🆔 application.id of the Kafka Streams application (the group id)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--verbose-members`

🔬 Also show the member epoch, target assignment and topology epoch of each member

#### `--wait-for-members NB`

⏳ Wait until the group has exactly this number of members, then describe it (a member  
killed leaves the group after streams.session.timeout.ms, 45 seconds by default; exit 1  
after `--max-wait`)

#### `--max-wait SECONDS`

⏱️ Max time in seconds to wait with `--wait-for-members` (default is 120)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `120`

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground streams group --application-id streams-rebalance-protocol
```

```bash
playground streams group --application-id streams-rebalance-protocol --wait-for-members 2
```

```bash
playground streams group --application-id streams-rebalance-protocol --verbose-members
```


