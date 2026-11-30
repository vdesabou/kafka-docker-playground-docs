# playground share-group config

⚙️ Configs of a share group

Wraps kafka-configs `--entity-type` groups. A group config can be set  
before the group exists. The most useful ones:  
share.auto.offset.reset (latest by default, earliest, by_duration:`<duration>`),  
share.record.lock.duration.ms, share.delivery.count.limit (5 by default),  
errors.deadletterqueue.topic.name and errors.deadletterqueue.copy.record.enable (CP 8.4).

## Usage

```bash
playground share-group config COMMAND
```

## Commands

- [get](playground%20share-group%20config%20get) - 🔎 Get the configs set on a share group
- [set](playground%20share-group%20config%20set) - ✏️ Set a config on a share group


