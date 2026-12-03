# playground streams group-config

⚙️ Show or change the configs of a streams group (KIP-1071)

With group.protocol=streams, settings that a classic Kafka Streams  
application has in its StreamsConfig are group configs, set on the  
broker (kafka-configs `--entity-type` groups `--entity-name`  
`<application.id>`): streams.num.standby.replicas (the client logs  
"Standby replicas are configured broker-side in the streams group  
protocol and will be ignored"), streams.session.timeout.ms,  
streams.heartbeat.interval.ms, streams.assignor.name...

⚠️ The group config names have no group. prefix:  
group.streams.num.standby.replicas is the broker default they fall  
back to, refused as a group config ("Unknown group config name").  
The broker bounds some of them: streams.session.timeout.ms must be  
between group.streams.min.session.timeout.ms and  
group.streams.max.session.timeout.ms (45000 to 60000 by default).

A change applies to the next assignment of the group, without a  
restart of the members (standby tasks show up within seconds).

Without `--set` or `--delete`, describes the configs of the group.

## Usage

```bash
playground streams group-config [OPTIONS]
```

## Options

#### `--application-id, -a APPLICATION_ID`

🆔 application.id of the Kafka Streams application (the group id)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--set CONFIG`

✏️ A config to set, as key=value (can be set several times), e.g. streams.num.standby.replicas=1

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--delete CONFIG`

🗑️ A config to delete, back to the broker default (can be set several times)

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground streams group-config --application-id streams-rebalance-protocol
```

```bash
playground streams group-config --application-id streams-rebalance-protocol --set streams.num.standby.replicas=1
```

```bash
playground streams group-config --application-id streams-rebalance-protocol --delete streams.num.standby.replicas
```


