# playground run

🕹️ Run any example !

🔥 It start an interactive mode where you'll be fully guided !

- `playground run`: 🔍 pick an example, guided
- `playground run -f <example.sh>`: 🚀 run that one directly
- `playground re-run`: ⚡ same example, same flags

Each run stops what was running, starts the environment the example asks  
for, brings up its containers, creates the connector and produces data.  
Credentials the example needs are loaded from `playground secrets`.

**🔢 Choosing versions**

- `--tag`: Confluent Platform version for every component
- `--connect-tag`: Confluent Platform version for connect only
- `--schema-registry-tag`, `--ksqldb-tag`, `--control-center-tag`: version for that component only
- `--connector-tag`: connector version from Confluent Hub
- `--connector-zip`: connector from a local zip
- `--connector-jar`: a single jar, dropped into the existing plugin
- `--connector-extra-version`: other connector version(s) next to it (KIP-891)

**🧰 Adding to the example**

- `--environment`: run a connector example under another security setup
- `--enable-<x>`: add control-center, ksqldb, flink, grafana, kcat...
- `--enable-sql-datagen`: continuous realistic data for CDC source examples
- `--benchmark`: benchmark the connector once the example succeeded
- `--connect-community-image`, `--kafka-community-image`: use community images instead of enterprise ones
- `--enable-kraft`: KRaft instead of Zookeeper for CP 7.4 to 7.9
- `--connect-log-level`: log levels set on connect before the connector is created

⛅ When running Confluent Cloud (ccloud) example:

All you have to do is to be already logged in with confluent CLI.

By default, a new Confluent Cloud environment with a Cluster will be created.

You can configure the new cluster by setting:

- `--cluster-type` (or `CLUSTER_TYPE` environment variable): The type of cluster (possible values: basic, standard and dedicated, default basic)
- `--cluster-cloud` (or `CLUSTER_CLOUD` environment variable): The Cloud provider (possible values: aws, gcp and azure, default aws)
- `--cluster-region` (or `CLUSTER_REGION` environment variable): The Cloud region (use confluent kafka region list to get the list, default eu-west-2 for aws, westeurope for azure and europe-west2 for gcp)
- `--cluster-environment` (or ENVIRONMENT environment variable) (optional): The environment id where want your new cluster (example: txxxxx)

In case you want to use your own existing cluster, you need to setup, in addition to previous ones:

- `--cluster-name` (or `CLUSTER_NAME` environment variable): The cluster name
- `--cluster-creds` (or `CLUSTER_CREDS` environment variable): The Kafka api key and secret to use, it should be separated with colon (example: `<API_KEY>:<API_KEY_SECRET>`)
- `--cluster-schema-registry-creds` (or `SCHEMA_REGISTRY_CREDS` environment variable) (optional, if not set, the key of another cluster of the same environment is reused, else a new one owned by you is created): The Schema Registry api key and secret to use, it should be separated with colon (example: `<SR_API_KEY>:<SR_API_KEY_SECRET>`)

📄 Run log  
The output is also written to a text file, passwords, api keys and  
tokens masked, ready to share with a colleague: the  
command to re-run, the versions, the host, the result and, for a  
failure, the errors of the connect container. Its path is printed at  
the end of the run. The last 50 are kept in  
/tmp/playground-run-logs.

- `--run-log-file`: write it to that file
- `--no-run-log`: don't write it
- `playground config run-log false | run-log-folder <folder>`

The masking is best-effort: review the file before sharing it  
outside Confluent.

❗ the containers of the previous example are stopped first (`playground stop`). To kill every container instead (`playground container kill-all`), run `playground config container-kill-all-before-run true`

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-run-and-versions  
🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%F0%9F%95%B9%EF%B8%8F-run-an-example-with-the-menu-or-with-flags

## Usage

```bash
playground run [OPTIONS]
```

## Dependencies

#### *fzf*

visit https://github.com/junegunn/fzf#installation to install

## Environment Variables

#### `PLAYGROUND_ENVIRONMENT`

🔐 Environment used when `--environment` is not set (plaintext by default in the examples), recorded as `--environment` in the history and re-run

#### `SQL_DATAGEN_DURATION`

⏱️ With `--enable-sql-datagen`, duration of the injection in minutes (default 10)

#### `SQL_DATAGEN_SESSIONS`

🔀 With `--enable-sql-datagen`, number of parallel sessions (default 5)

#### `BENCHMARK_LOAD_SCRIPT`

📜 With `--enable-sql-datagen` or `--benchmark`, load script to use instead of benchmark-load.bash (file of the example folder, or absolute path)

#### `BENCHMARK_ARGS`

🏎️ With `--benchmark`, extra flags for playground connector benchmark (e.g. "`--nb-records` 10000000 `--record-size` 100" or "`--mode` steady `--duration` 5m")

#### `PG_CCLOUD_SERVICE_ACCOUNT_ACL_EXCLUDE`

🙈 With `--ccloud-service-account`, regex of the ACLs not to create, matched on `<OPERATION>` `<ResourceType>:<name>` [prefix] (e.g. "READ Group:")

## Options

#### `--environment ENVIRONMENT`

🔐 The environment to start when running a connector example

- plaintext
- ccloud
- cfk
- cfk-rbac
- ansible (cp-ansible: Confluent Platform installed by the confluent.platform.all playbook)
- ansible-sasl-ssl (the same, with SASL/PLAIN and SSL on every listener)
- 2way-ssl
- kerberos
- ldap-authorizer-sasl-plain
- ldap-sasl-plain
- rbac-sasl-plain
- rbac-oauth
- sasl-oauthbearer
- sasl-plain
- sasl-scram
- sasl-ssl
- ssl_kerberos

Default is `PLAYGROUND_ENVIRONMENT` when it is exported in your shell (it is then  
added to the flags of the run), plaintext otherwise. Not available with  
ccloud examples (they run against Confluent Cloud).  
This is only supported when example is a connector example

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `ccloud`, `cfk`, `cfk-rbac`, `ansible`, `ansible-sasl-ssl`, `plaintext`, `sasl-ssl`, `sasl-plain`, `2way-ssl`, `sasl-scram`, `kerberos`, `ssl_kerberos`, `ldap-authorizer-sasl-plain`, `ldap-sasl-plain`, `rbac-sasl-plain`, `rbac-oauth`, `sasl-oauthbearer`

#### `--file, -f FILE`

🔖 Example file to run

❕ It must be absolute full path

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--open, -o`

📖 Opening example files (including docker-compose file) with text editor set with playground config editor `<editor>` (default is code)

#### `--tag TAG`

🎯 Confluent Platform (CP) version to use. Applies to all components (broker, connect, schema registry, ksqlDB, etc...)

It sets TAG environment variable

Must be greater or equal to 5.3.0

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--connect-tag CONNECT_TAG`

🔗 Confluent Platform (CP) version to use. Applies to connect only.

It sets `CP_CONNECT_TAG` environment variable

Must be greater or equal to 5.3.0

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--schema-registry-tag SCHEMA_REGISTRY_TAG`

🔰 Confluent Platform (CP) version to use for schema registry only

It sets `CP_SCHEMA_REGISTRY_TAG` environment variable

❗ not supported with ccloud examples (schema registry is in Confluent Cloud)

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--ksqldb-tag KSQLDB_TAG`

🎏 Confluent Platform (CP) version to use for ksqlDB server and CLI only, with `--enable-ksqldb`

It sets `CP_KSQL_TAG` and `CP_KSQL_CLI_TAG` environment variables

❗ not supported with ccloud examples

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--control-center-tag CONTROL_CENTER_TAG`

💠 Control Center version to use, with `--enable-control-center`

It sets `CP_CONTROL_CENTER_TAG` environment variable

With Control Center Next Gen (default), this is the version of the confluentinc/cp-enterprise-control-center-next-gen image (for example 2.2.0, default is latest)

With `--enable-legacy-control-center`, this is a CP version (\< 8), by default the one of `--tag`

#### `--ansible-inventory ANSIBLE-INVENTORY`

📋 ansible and ansible-sasl-ssl environments only: the cp-ansible inventory (hosts.yml) of the customer, deployed instead of the generated one

Its variables are kept (all.vars, group vars, host vars: listeners, security, custom properties, confluent_package_version, installation_method...), its hosts become the playground hosts (the n-th host of kafka_broker is broker, broker2, broker3...), and only what cannot work here is changed and printed: connection variables (ansible_host, ansible_user, ansible_ssh_\*, ansible_become\*), host names of the customer in the variables, vault values (no vault password), customer certificates (ssl_custom_certs: the certificates are generated by cp-ansible), customer package mirrors.

Also settable with `ANSIBLE_CUSTOMER_INVENTORY` environment variable.

#### `--client-version CLIENT_VERSION`

☕ Version of the client library that the example builds, for example the customer's version

It sets `CLIENT_VERSION` environment variable:

- java applications built with the Apache Kafka clients (Kafka Streams, producers, consumers, for example other/kafka-streams): the Apache Kafka version (for example 3.7.1), used as `KAFKA_CLIENT_TAG` (mvn -Dkafka.client.tag) instead of the X.Y.0 matching the CP version

- client examples (other/client-\*, ccloud/client-\*): the version of their Confluent client (librdkafka, confluent-kafka-go, confluent-kafka-python…), see their README

It can differ from the brokers, a patch version included

🎓 Tip: use `<tab>` completion to trigger fzf completion: it lists the published versions of the client that the example (-f, typed before, else the last run) builds

🎓 Tip: the interactive menu only offers it for the examples that use it

#### `--connector-tag CONNECTOR_TAG`

🔗 Connector version to use

By default, for each connector, the latest available version on Confluent Hub is used

🎓 Tip: set to " " in order to select the version dynamically (for Confluent plugins, the preview shows the release notes of each version)

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--connector-zip`

#### `--connector-zip CONNECTOR_ZIP`

🤐 Connector zip to use

❕ It must be absolute full path

🎓 Tip: use `<tab>` completion to trigger fzf completion  
use playground config folder_zip_or_jar `<folder1>` `<folder2>`... (default is home folder and current folder is always included) to configure where to search the files  
use `<option+enter>` to use the value you typed manually

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--connector-tag`

#### `--connector-jar CONNECTOR_JAR`

🤎 Connector jar to use

❕ It must be absolute full path

🎓 Tip: use `<tab>` completion to trigger fzf completion  
use playground config folder_zip_or_jar `<folder1>` `<folder2>`... (default is home folder and current folder is always included) to configure where to search the files  
use `<option+enter>` to use the value you typed manually

#### `--connector-extra-version VERSION`

🔢 Other version(s) of the connector plugin, installed next to the version of the example (comma-separated, for example 1.7.12,1.7.13)

CP 8.1+ (KIP-891): a connector picks a version with "connector.plugin.version": "1.7.12", and runs the latest version installed without it. Then `playground connector plugins` lists the versions installed, and `playground connector status` the version each connector and task runs.

Then `playground connector set-plugin-version --connector <name> --version <version>` moves a connector to one of them (latest: back to the default).

Each version goes in a version-`<version>` subfolder of the plugin folder (a separate plugin location, with its own class loader). A bare version is for the first Confluent Hub plugin of the example (the order of `CONNECT_PLUGIN_PATH`); owner/name:version for another one, for example 1.6.3,confluentinc/kafka-connect-http:1.7.12.

Only a plugin that reports its version can be picked: datagen before 0.7.4 and the SMTs of confluentinc/connect-transforms report none ('null' or 'undefined' in `playground connector plugins --all`).

🎓 Tip: set to " " in order to select the version dynamically

#### `--enable-ksqldb`

🚀 Enable ksqlDB

❗ not supported with ccloud examples

By default, ksqldb-server and ksqldb-cli containers are not started for every test

#### `--enable-rest-proxy`

🧲 Enable Rest Proxy

❗ not supported with ccloud examples

By default, rest-proxy container is not started for every test

#### `--enable-control-center`

💠 Enable Control Center

By default, control-center container is not started for every test

Control Center is reachable at http://127.0.0.1:9021

#### `--enable-flink`

🐿️ Enable Flink

❗ not supported with ccloud examples

By default, flink is not started for every test

Once enabled, the CLI will ask if you need to download any connectors. Based on the response, you can download one or more connectors from Flink maven repository.

To skip the question (in a script or CI), set `FLINK_URL` to the jar(s) to download, e.g. the Kafka SQL connector.

Flink UI and REST API: http://127.0.0.1:18081

🎓 Tip: run Flink SQL and manage the jobs with `playground flink sql|list-jobs|cancel`, see the flink/flink-sql-kafka example.

#### `--enable-conduktor`

🐺 Enable Conduktor Platform

By default, Conduktor Platform container is not started for every test

Conduktor is reachable at http://127.0.0.1:8080/console (create your admin account on first launch)

#### `--enable-multiple-brokers`

3️⃣ Enable multiple brokers

By default, there is only one broker node enabled. With 3 brokers (ids  
1, 2 and 3), the internal topics (consumer offsets, transactions,  
connect, schemas, license...) have 3 replicas and a min ISR of 2, like  
in production: a broker can stop without making them unavailable.

#### `--enable-multiple-connect-workers`

🥉 Enable multiple connect worker node

By default, there is only one connect worker node enabled

#### `--enable-multiple-controllers`

🗳️ Enable multiple controllers

By default, there is only one KRaft controller (or one ZooKeeper node  
with CP \< 8 in ZooKeeper mode). With this flag, the quorum has 3 nodes,  
so that one of them can stop without making the cluster unavailable:

- KRaft mode: controllers controller, controller2 and controller3

(node ids 4, 5 and 6)

- ZooKeeper mode: zookeeper, zookeeper2 and zookeeper3

- cfk / cfk-rbac: 3 replicas on the KRaftController CR (pods

kraftcontroller-0, kraftcontroller-1 and kraftcontroller-2), or on  
the Zookeeper CR with cfk in ZooKeeper mode (pods zookeeper-0,  
zookeeper-1 and zookeeper-2)

❗ not supported with ccloud examples, ignored with the mdc-\*  
environments

#### `--enable-jmx-grafana`

Enable Grafana, Prometheus and Pyroscope

📊 Grafana is reachable at http://127.0.0.1:3000 (login/password is admin/password)

🛡️ Prometheus is reachable at http://127.0.0.1:9090

📛 Pyroscope is reachable at http://127.0.0.1:4040

#### `--enable-kcat`

🐈‍⬛ Enable kcat

❗ not supported with ccloud examples

You can use it with:

`$ docker exec kcat kcat -b broker:9092 -L`

#### `--enable-sql-datagen`

🌪️ Enable SQL Datagen injection

Once the example succeeded, rows are injected with the benchmark-load.bash next to the example script (the load of  
playground connector benchmark): one row per transaction, in parallel sessions, for a few minutes, while Grafana shows  
the connector. Works with the JDBC, Debezium, Oracle CDC and XStream source examples (Oracle, MySQL, MariaDB,  
PostgreSQL, SQL Server), self-managed and fully managed, and with their reproduction models.

`SQL_DATAGEN_DURATION` (minutes, default 10) and `SQL_DATAGEN_SESSIONS` (default 5) change the duration and the number of  
parallel sessions, `BENCHMARK_LOAD_SCRIPT` another load script than benchmark-load.bash (see playground connector  
benchmark). If the injection fails, the command exits with its exit code.

#### `--benchmark`

🏎️ Benchmark the connector once the example succeeded

Runs playground connector benchmark on the connector of the example: a  
drain of the load of a source (benchmark-load.bash next to the example  
script) or of the records produced by a sink example, then the  
throughput, the HTML report and where the task time went. Self-managed  
and fully managed connectors, not with the cfk environment.

`--benchmark` takes no value: the flags of playground connector benchmark  
go in the `BENCHMARK_ARGS` environment variable, for instance a backlog of  
10 million records of 100 bytes:

`BENCHMARK_ARGS`="`--nb-records` 10000000 `--record-size` 100" playground run -f csv.sh `--benchmark`

or a steady run: `BENCHMARK_ARGS`="`--mode` steady `--duration` 5m".  
`BENCHMARK_LOAD_SCRIPT` selects another load script than benchmark-load.bash.  
If the benchmark fails, the command exits with its exit code.

#### `--run-log-file FILE`

📄 Write the masked log of this run to this file, instead of the run log folder

Same file as the one written by default (see `playground config run-log`), at this path.

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--no-run-log`

#### `--no-run-log`

🙈 Don't write the masked log of this run (see `playground config run-log`)

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--run-log-file`

#### `--connect-community-image`

🌱 Use the community connect image (confluentinc/cp-kafka-connect) instead of the enterprise one (confluentinc/cp-server-connect)

It sets `CP_CONNECT_IMAGE` environment variable

Monitoring interceptors are disabled, as they are not part of the community image

#### `--kafka-community-image`

🌿 Use the community kafka image (confluentinc/cp-kafka) instead of the enterprise one (confluentinc/cp-server)

It sets `CP_KAFKA_IMAGE` environment variable

Confluent Metrics Reporter and Telemetry Reporter are disabled, as they are not part of the community image

#### `--enable-kraft`

🛰️ Start Confluent Platform in KRaft mode

It sets `ENABLE_KRAFT` environment variable

Only useful for CP versions from 7.4 to 7.9, where Zookeeper is used by default (KRaft is always used for CP \>= 8)

#### `--enable-legacy-control-center`

👨‍🦳 Use legacy Control Center (confluentinc/cp-enterprise-control-center) instead of Control Center Next Gen

It sets `ENABLE_LEGACY_CONTROL_CENTER` environment variable

Legacy Control Center is not available for CP \>= 8. It implies `--enable-control-center`

#### `--connect-log-level CONNECT-LOG-LEVEL`

🔊 Log level(s) to set on connect, as a comma separated list of `<package>`=`<level>` (level is one of INFO, WARN, DEBUG, TRACE)

They are applied with `playground debug log-level set` as soon as the environment is started and connect is ready, so before the example creates its connector

Example: `--connect-log-level` "io.confluent.connect.s3=TRACE,org.apache.kafka.connect.runtime.WorkerSinkTask=DEBUG"

#### `--cluster-cloud CLUSTER-CLOUD`

🌤 The cloud provider: aws, gcp or azure. Default is aws

🎓 Tip: you can also use `CLUSTER_CLOUD` environment variable

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `aws`, `gcp`, `azure`

#### `--cluster-type CLUSTER-TYPE`

🔋 The cluster type: basic, standard or dedicated. Default is basic

🎓 Tip: you can also use `CLUSTER_TYPE` environment variable

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `basic`, `standard`, `dedicated`

#### `--cluster-region CLUSTER-REGION`

🗺 The Cloud region.

🎓 Tip: you can also use `CLUSTER_REGION` environment variable  
🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--cluster-environment CLUSTER-ENVIRONMENT`

🌐 The environment id where want your new cluster (example: txxxxx)

ℹ️ Optional, if not set, new environment will be created

🎓 Tip: you can also use ENVIRONMENT environment variable  
🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--cluster-name CLUSTER-NAME`

🎰 The cluster name.

❣️ Only required if you want to use your own existing cluster

🎓 Tip: you can also use `CLUSTER_NAME` environment variable  
🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--cluster-creds CLUSTER-CREDS`

🔒 The Kafka api key and secret to use, it should be separated with colon (example: `<API_KEY>:<API_KEY_SECRET>`)

❣️ Only required if you want to use your own existing cluster

🎓 Tip: you can also use `CLUSTER_CREDS` environment variable

#### `--cluster-schema-registry-creds CLUSTER-SCHEMA-REGISTRY-CREDS`

🔒 The Schema Registry api key and secret to use, it should be separated with colon (example: `<SR_API_KEY>:<SR_API_KEY_SECRET>`)

ℹ️ Optional, if not set, the key of another cluster of the same environment already used on this machine is reused, else a new API key owned by you is created (no service account)

❣️ Only required if you want to use your own existing cluster

🎓 Tip: you can also use `SCHEMA_REGISTRY_CREDS` environment variable

#### `--ccloud-service-account`

👤 Run the fully managed connectors with a service account (kafka.auth.mode=`SERVICE_ACCOUNT`)

Instead of the API key of the example, each fully managed or custom  
connector gets its own service account, with the ACLs listed in  
https://docs.confluent.io/cloud/current/connectors/service-account.html  
(derived from the connector config), and the owner of  
`CONFLUENT_CLOUD_API_KEY` gets the Assigner role on it. The example is  
not changed.

The service accounts and their ACLs are deleted with the connectors  
(playground connector delete, end-of-run cleanup, playground  
cloud-resources cleanup).

🎓 Tip: to reproduce an authorization error, delete or deny an ACL with  
`playground rbac acl delete|create --connector <connector> [--deny],`  
restart the connector and run playground connector diagnose.  
`PG_CCLOUD_SERVICE_ACCOUNT_ACL_EXCLUDE` skips ACLs when they are created.

🎬 Bite size session: https://kafka-docker-playground.io/#/sessions?id=%F0%9F%91%A4-a-fully-managed-connector-with-a-service-account-loses-an-acl

#### `--ccloud-service-account-acls PROFILE`

🚦 ACLs of the service accounts created by `--ccloud-service-account` (implies it)

- **docs**: the ACLs of the documentation, derived from the connector config (default)
- **full**: every operation on every topic, group and transactional id (same as the API key of the example)
- **none**: no ACL, add them with playground rbac acl create `--connector` `<connector>`

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `docs`, `full`, `none`

#### `--ccloud-service-account-id SERVICE-ACCOUNT`

👤 Use this existing service account (sa-xxxxx) for the fully managed connectors, as is (implies `--ccloud-service-account`)

No ACL is created nor deleted, and the service account is kept.

## Examples

```bash
playground run (interactive mode)
```

```bash
BENCHMARK_ARGS="--nb-records 10000000 --record-size 100" playground run -f connect/connect-spool-dir-source/csv.sh --benchmark
```


