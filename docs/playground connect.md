# playground connect

🏗️ Connect cluster commands: the worker group and the config topic

`playground connector ...` looks at one connector. These look at the  
Connect cluster that runs them:

- **describe**: the worker group: members, generation, leader, protocol, assignment per worker, scheduled rebalance, internal topics, session key
- **config-topic**: every record of the config topic, decoded: configs, task configs, commits, target states, session keys, loggers

🎓 Tip: the timeline of one connector (status and config changes) is  
`playground connector history --connector <name>`.

## Usage

```bash
playground connect COMMAND
```

## Commands

- [config-topic](playground%20connect%20config-topic) - 📜 Decode the config topic of the Connect cluster, record by record
- [describe](playground%20connect%20describe) - 🏗️ Describe the worker group of the Connect cluster


