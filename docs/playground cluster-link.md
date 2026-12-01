# playground cluster-link

🔗 Cluster Linking commands (Confluent Platform)

Cluster links and mirror topics, with kafka-cluster-links, kafka-mirrors  
and kafka-configs `--cluster-link`. A link and its mirror topics are  
created on the destination cluster, except for the second halves of  
bidirectional and source-initiated links. In an mdc-\* environment, pick  
the cluster with `--cluster` us|europe. Works on plaintext, secured  
environments and cfk (Confluent Cloud: use the confluent CLI).

- **create**: create a cluster link (`--source-cluster` finds its id)
- **list**: cluster links, their state (`--wait-for-state`)
- **describe**: configs and state of a link
- **delete**: delete a cluster link
- **config**: get or set the configs of a link
- **mirror**: create, list, describe, promote, fail over mirror topics

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/multi-data-center/cluster-linking

## Usage

```bash
playground cluster-link COMMAND
```

## Topic commands

- [config](playground%20cluster-link%20config) - ⚙️ Configs of a cluster link
  - [get](playground%20cluster-link%20config%20get) - 🔎 Get the configs of a cluster link
  - [set](playground%20cluster-link%20config%20set) - ✏️ Set configs on a cluster link
- [create](playground%20cluster-link%20create) - 🆕 Create a cluster link
- [delete](playground%20cluster-link%20delete) - 🗑️ Delete a cluster link
- [describe](playground%20cluster-link%20describe) - 🔬 Describe a cluster link (configs and state)
- [list](playground%20cluster-link%20list) - 📋 List cluster links
- [mirror](playground%20cluster-link%20mirror) - 🪞 Mirror topics of cluster links
  - [create](playground%20cluster-link%20mirror%20create) - 🆕 Create a mirror topic
  - [describe](playground%20cluster-link%20mirror%20describe) - 🔬 Describe mirror topics: state and lag of each partition
  - [failover](playground%20cluster-link%20mirror%20failover) - 🚨 Fail over mirror topics: make them writable right away, without waiting for the source (disaster recovery)
  - [list](playground%20cluster-link%20mirror%20list) - 📋 List mirror topics
  - [pause](playground%20cluster-link%20mirror%20pause) - ⏸️ Pause the replication of mirror topics
  - [promote](playground%20cluster-link%20mirror%20promote) - ⬆️ Promote mirror topics: wait until they caught up with the source, then make them writable (planned migration)
  - [resume](playground%20cluster-link%20mirror%20resume) - ▶️ Resume the replication of paused mirror topics


