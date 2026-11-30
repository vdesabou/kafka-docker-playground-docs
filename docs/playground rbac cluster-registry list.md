# playground rbac cluster-registry list

📋 List the clusters of the cluster registry

With `--cluster-name`, exits with 1 when that cluster is not registered.

## Usage

```bash
playground rbac cluster-registry list [OPTIONS]
```

## Options

#### `--cluster-name, -n CLUSTER-NAME`

🏷️ Only this cluster (exit 1 when it is not registered)

#### `--json`

🤖 Print the JSON answered by MDS

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground rbac cluster-registry list
```

```bash
playground rbac cluster-registry list --cluster-name playground-kafka
```


