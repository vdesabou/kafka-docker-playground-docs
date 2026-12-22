# playground connect

🏗️ Connect cluster commands: the worker group and the config topic

`playground connector ...` looks at one connector. These look at the  
Connect cluster that runs them:

- **describe**: the worker group: members, health, generation, leader, protocol, assignment per worker, scheduled rebalance, internal topics, session key
- **health**: GET /health of each worker (KIP-1017): healthy, starting, or blocked
- **leader**: the name of the leader worker (JMX, also on cfk)
- **plugins**: the connector plugins installed on the workers (`--all`: transforms, converters, predicates)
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
- [health](playground%20connect%20health) - 🩺 Health of the Connect workers (GET /health, KIP-1017)
- [leader](playground%20connect%20leader) - 👑 Display Connect Worker leader name using JMX MBean leader-name from kafka.connect:type=connect-worker-rebalance-metrics
- [plugins](playground%20connect%20plugins) - 🎨 Show all connector plugins installed. You can also display transforms, converters and predicates using `--all` flag


