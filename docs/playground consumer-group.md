# playground consumer-group

👥 Consumer group commands

Inspect any consumer group (not only the ones of sink connectors): which  
groups exist, their state and members, and the committed offsets and lag  
per partition. Works on plaintext, secured environments, cfk and  
Confluent Cloud.

- **list**: consumer groups, optionally with their state and type
- **describe**: committed offsets and lag, or `--state`, or `--members`
- **consume**: a member of a group (classic or consumer protocol)
- **reset-offsets**: rewind or fast-forward a group (earliest, latest, datetime...)
- **delete**: delete a group, or its offsets for one topic

🎓 Tip: for a sink connector, `playground connector show-lag` follows the  
lag until it reaches 0.

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-offsets-and-lag  
🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%E2%8F%AA-the-lag-of-a-sink-is-stuck

## Usage

```bash
playground consumer-group COMMAND
```

## Topic commands

- [consume](playground%20consumer-group%20consume) - 📥 Run a member of a consumer group
- [delete](playground%20consumer-group%20delete) - 🗑️ Delete a consumer group, or its offsets for one topic
- [describe](playground%20consumer-group%20describe) - 🔬 Describe consumer group
- [list](playground%20consumer-group%20list) - 👥 List consumer groups
- [reset-offsets](playground%20consumer-group%20reset-offsets) - ⏪ Reset the committed offsets of a consumer group


