# playground cluster-link mirror

🪞 Mirror topics of cluster links

Wraps kafka-mirrors, on the cluster of the mirror topics (the  
destination).

## Usage

```bash
playground cluster-link mirror COMMAND
```

## Commands

- [create](playground%20cluster-link%20mirror%20create) - 🆕 Create a mirror topic
- [describe](playground%20cluster-link%20mirror%20describe) - 🔬 Describe mirror topics: state and lag of each partition
- [failover](playground%20cluster-link%20mirror%20failover) - 🚨 Fail over mirror topics: make them writable right away, without waiting for the source (disaster recovery)
- [list](playground%20cluster-link%20mirror%20list) - 📋 List mirror topics
- [pause](playground%20cluster-link%20mirror%20pause) - ⏸️ Pause the replication of mirror topics
- [promote](playground%20cluster-link%20mirror%20promote) - ⬆️ Promote mirror topics: wait until they caught up with the source, then make them writable (planned migration)
- [resume](playground%20cluster-link%20mirror%20resume) - ▶️ Resume the replication of paused mirror topics


