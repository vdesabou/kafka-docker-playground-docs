# playground rbac cluster-registry register

🏷️ Register a cluster in the cluster registry

The ids come from MDS (the Kafka cluster id, and the cluster name of  
the component: schema-registry, connect-cluster, ksql-cluster).  
Registering an existing name again overwrites its entry.

Default hosts (the containers of the rbac-sasl-plain and rbac-oauth  
environments): kafka broker:10091 (TOKEN listener, the docs ask  
for a port that supports RBAC token authentication) with  
`SASL_PLAINTEXT`, schema-registry schema-registry:8081, connect  
connect:8083, ksqldb ksqldb-server:8088 with HTTP.

## Usage

```bash
playground rbac cluster-registry register [OPTIONS]
```

## Options

#### `--cluster-name, -n CLUSTER-NAME`

🏷️ Cluster name: English letters, digits, _ and - only, case-sensitive

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--type TYPE`

🎯 Type of cluster (default is kafka)

| Attributes      | &nbsp;
|-----------------|-------------
| Default Value:  | `kafka`
| Allowed Values: | `kafka`, `schema-registry`, `connect`, `ksqldb`

#### `--hosts HOSTS`

🌐 Hosts of the cluster, host:port[,host:port]

ℹ️ If not set, the container of the environment (see above)

#### `--protocol PROTOCOL`

🔌 Protocol of the hosts

ℹ️ If not set, `SASL_PLAINTEXT` for kafka, HTTP for the other types

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `SASL_PLAINTEXT`, `SASL_SSL`, `HTTP`, `HTTPS`

#### `--verbose, -v`

🐞 Show command being ran.

## Examples

```bash
playground rbac cluster-registry register --cluster-name playground-kafka
```

```bash
playground rbac cluster-registry register --cluster-name playground-connect --type connect
```

```bash
playground rbac cluster-registry register --cluster-name playground-kafka --hosts broker:10091,broker2:10091 --protocol SASL_PLAINTEXT
```


