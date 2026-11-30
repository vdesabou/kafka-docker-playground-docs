# playground rbac cluster-registry unregister

🗑️ Unregister a cluster from the cluster registry

This command does not delete role bindings: list them with  
playground rbac role-binding list.

## Usage

```bash
playground rbac cluster-registry unregister [OPTIONS]
```

## Options

#### `--cluster-name, -n CLUSTER-NAME`

🏷️ Cluster name

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground rbac cluster-registry unregister --cluster-name playground-kafka
```


