# playground rbac cluster-registry

🏷️ Cluster registry commands

Register clusters by name in MDS (POST /security/1.0/registry/clusters),  
so that role bindings can use the name instead of the cluster ids  
(playground rbac role-binding create `--cluster-name` `<name>`). The name  
is an alias: renaming a cluster does not change its role bindings.

Registering needs the MDS super.user or SystemAdmin for the first  
registration of a cluster, SystemAdmin or ClusterAdmin on it after:  
the commands run as superUser.

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/other/rbac-cluster-registry

## Usage

```bash
playground rbac cluster-registry COMMAND
```

## RBAC commands

- [list](playground%20rbac%20cluster-registry%20list) - 📋 List the clusters of the cluster registry
- [register](playground%20rbac%20cluster-registry%20register) - 🏷️ Register a cluster in the cluster registry
- [unregister](playground%20rbac%20cluster-registry%20unregister) - 🗑️ Unregister a cluster from the cluster registry


