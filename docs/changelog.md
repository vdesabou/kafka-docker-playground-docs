# 📜 Change Log

## January 2027
##### 🌟 Enhancements

- 👾⬆️ Upgrade playground to default CP 8.4.2 [#11188](https://github.com/vdesabou/kafka-docker-playground/issues/11188)

##### 🐛 Bugs

- 🐛🔥 get-ci-result: a failed GitHub search is reported as "no open CI issue" with a ✅ [#11194](https://github.com/vdesabou/kafka-docker-playground/issues/11194)
- 🐛🧭 find-command: the synonym oom matches TooManyTasksException (connector status first for memory questions) [#11191](https://github.com/vdesabou/kafka-docker-playground/issues/11191)
- 🐛🐳 ClickHouse examples: the clickhouse-server image has no shell any more (failed to exec 'bash') [#11190](https://github.com/vdesabou/kafka-docker-playground/issues/11190)

## December 2026
##### 🌟 Enhancements

- 🧠🔑 gcp: run the GCS sink / source and Pub/Sub source examples without a service account key (credentials provider class) [#11171](https://github.com/vdesabou/kafka-docker-playground/issues/11171)
- 🧠🔑 stored Confluent Cloud API keys: replaced before the 30-day expiration warning emails [#11169](https://github.com/vdesabou/kafka-docker-playground/issues/11169)
- 🧠🔑 rotate CONFLUENT\_CLOUD\_API\_KEY and AUDIT\_LOG\_CLUSTER\_API\_KEY too (--rotate-keys and automatic renewal) [#11167](https://github.com/vdesabou/kafka-docker-playground/issues/11167)
- 🧠🔑 playground account ccloud setup --rotate-keys: new expiring API keys for every stored key [#11165](https://github.com/vdesabou/kafka-docker-playground/issues/11165)
- 🧠🏗️ move worker-level commands to playground connect: health, leader, plugins [#11160](https://github.com/vdesabou/kafka-docker-playground/issues/11160)
- 🧠🏗️ connect describe + config-topic: the worker group and the config topic of a Connect cluster [#11158](https://github.com/vdesabou/kafka-docker-playground/issues/11158)
- 🧠🪪 debug oauth: check OAuth (OAUTHBEARER) from a container step by step [#11156](https://github.com/vdesabou/kafka-docker-playground/issues/11156)
- 🧠🎟️ debug kerberos: check Kerberos from a container step by step (KDC, clock, keytab, kinit, service tickets) [#11154](https://github.com/vdesabou/kafka-docker-playground/issues/11154)
- 🧠🧪 analyze config: best-practice warnings on worker, broker, producer and consumer .properties files [#11152](https://github.com/vdesabou/kafka-docker-playground/issues/11152)
- 🧠🎛️ connector effective-config: the client configs the tasks of a connector really use, and where each value comes from [#11150](https://github.com/vdesabou/kafka-docker-playground/issues/11150)
- ⭐🏦 Licensing deep dive and lab, remove ccloud/connect-centralized-license [#11133](https://github.com/vdesabou/kafka-docker-playground/issues/11133)
- 🧹👽 Turn the KIP-1054 external schemas example into a real test, with the failure it fixes [#11131](https://github.com/vdesabou/kafka-docker-playground/issues/11131)
- 🧹🏷️ Tag the security group created by the Redshift examples [#11118](https://github.com/vdesabou/kafka-docker-playground/issues/11118)
- 👾⚖️ Add exactly-once source / per-connector offsets topic and tasks.max.enforce examples [#11113](https://github.com/vdesabou/kafka-docker-playground/issues/11113)
- 👾🔁 Add errors.retry.timeout example: which converter errors are retried before the DLQ [#11108](https://github.com/vdesabou/kafka-docker-playground/issues/11108)
- 👾🧩 Add Connect plugin discovery example (KIP-898 plugin.discovery, connect-plugin-path) [#11105](https://github.com/vdesabou/kafka-docker-playground/issues/11105)
- 👾⚖️ Add Connect worker rebalancing example, playground container stop|start, connector status flags tasks of a dead worker [#11101](https://github.com/vdesabou/kafka-docker-playground/issues/11101)
- 🧠🗺️ playground status: verdict line, --json / --fail-on-error, other checkouts, faults, web UIs, sink lag [#11100](https://github.com/vdesabou/kafka-docker-playground/issues/11100)
- 👾🌀 Add WarpStream example [#11096](https://github.com/vdesabou/kafka-docker-playground/issues/11096)
- 👾🗄️ Add Cassandra Sink Fully Managed Connector example [#11093](https://github.com/vdesabou/kafka-docker-playground/issues/11093)
- 👾⚡ Add Lightning Tables and Real-Time Context Engine examples [#11089](https://github.com/vdesabou/kafka-docker-playground/issues/11089)
- 🧠🖇️ playground topic produce --reference: schema references for Avro, JSON Schema and Protobuf, with a full example [#11068](https://github.com/vdesabou/kafka-docker-playground/issues/11068)
- 🧠📨 topic produce: realistic Avro values from the field names, and a faker attribute [#11061](https://github.com/vdesabou/kafka-docker-playground/issues/11061)
- 🧠🔥 CI issues: a failure digest of the sanitized output instead of no log [#11055](https://github.com/vdesabou/kafka-docker-playground/issues/11055)
- 🧠🔑 fm-gcp-firestore-sink: run without a GCP service account key (gcloud login) [#11004](https://github.com/vdesabou/kafka-docker-playground/issues/11004)
- 🧠🔏 connect-databricks-delta-lake-sink: run without static staging keys (SSO / short-lived AWS credentials) [#10998](https://github.com/vdesabou/kafka-docker-playground/issues/10998)
- 🧠📦 vendor-licensed 3rd-party files from a private release, readable by CI [#10987](https://github.com/vdesabou/kafka-docker-playground/issues/10987)
- 🧠📦 3rd-party files with a public vendor download no longer need the S3 bucket [#10985](https://github.com/vdesabou/kafka-docker-playground/issues/10985)
- 🧠🔑 aws check scoped to the example that runs, no on-prem logs for fully managed examples [#10980](https://github.com/vdesabou/kafka-docker-playground/issues/10980)
- 🧹☁️ Remove the GitHub OIDC cloud logins of CI [#10963](https://github.com/vdesabou/kafka-docker-playground/issues/10963)
- 🧠🔐 ci: scan commits for secrets with GitGuardian ggshield [#10955](https://github.com/vdesabou/kafka-docker-playground/issues/10955)
- 👾🕸️ Add Neo4j Sink connector example [#10940](https://github.com/vdesabou/kafka-docker-playground/issues/10940)
- 🧠🔐 ccloud fm-gcp examples: run without a service account key (provider integration, ADC, workload identity federation in CI) [#10924](https://github.com/vdesabou/kafka-docker-playground/issues/10924)
- 🧠🔐 ccloud fm-aws examples: authenticate with a Confluent Cloud provider integration (no static AWS keys in the connector) [#10921](https://github.com/vdesabou/kafka-docker-playground/issues/10921)
- 🧠🔐 ci: skip the Dynamics 365 CRM source example (client secret only, no static secrets in CI) [#10917](https://github.com/vdesabou/kafka-docker-playground/issues/10917)
- 🧠🔐 aws: run the assume-role examples with short-lived credentials (no second account key) [#10915](https://github.com/vdesabou/kafka-docker-playground/issues/10915)
- 🧠🔐 ci: skip the GCP examples that need a service account key (no static keys in CI) [#10913](https://github.com/vdesabou/kafka-docker-playground/issues/10913)
- 🧠🔐 azure: CI logs in with GitHub OIDC (no client secret) [#10907](https://github.com/vdesabou/kafka-docker-playground/issues/10907)
- 🧠🔐 account azure: use your own az login when no service principal is stored [#10905](https://github.com/vdesabou/kafka-docker-playground/issues/10905)
- ⭐🔐 gcp: support ADC (Application Default Credentials) for self-managed examples and account gcp check [#10903](https://github.com/vdesabou/kafka-docker-playground/issues/10903)
- 🧠🔐 account aws: support SSO / short-lived creds for the assume-role variants (second account) [#10902](https://github.com/vdesabou/kafka-docker-playground/issues/10902)
- 👾🔐 Add CSFLE example with a real KMS (HashiCorp Vault) [#10893](https://github.com/vdesabou/kafka-docker-playground/issues/10893)
- 👾🔓 Add Connect worker OAuth to Kafka + Schema Registry (no RBAC) example [#10892](https://github.com/vdesabou/kafka-docker-playground/issues/10892)
- 👾🔐 Add external config providers example (env, directory, HashiCorp Vault) [#10891](https://github.com/vdesabou/kafka-docker-playground/issues/10891)
- 👾⏳ Add certificate expiry and rotation example [#10890](https://github.com/vdesabou/kafka-docker-playground/issues/10890)
- 👾🔑 Add PEM keystores example for the Connect worker [#10889](https://github.com/vdesabou/kafka-docker-playground/issues/10889)
- 🧠🔐 Add .hashicorp/vault-radar/ignore.yaml for example scripts that only hold secret-shaped references [#10888](https://github.com/vdesabou/kafka-docker-playground/issues/10888)
- 👾🔑 Add TLS examples for RabbitMQ (mTLS with EXTERNAL), ActiveMQ and JMS ActiveMQ [#10877](https://github.com/vdesabou/kafka-docker-playground/issues/10877)
- 👾🔑 Add a JDBC Azure SQL Database source connector example with Microsoft Entra ID authentication [#10875](https://github.com/vdesabou/kafka-docker-playground/issues/10875)
- 👾🔐 Add TLS and mTLS variants of the JDBC MariaDB source and sink connector examples [#10870](https://github.com/vdesabou/kafka-docker-playground/issues/10870)
- 👾🔐 Add mTLS and password variant of the Redis Sink connector example [#10867](https://github.com/vdesabou/kafka-docker-playground/issues/10867)
- 👾🔐 Add TLS and password authentication variant of the Cassandra Sink connector example [#10866](https://github.com/vdesabou/kafka-docker-playground/issues/10866)
- 👾🔐 Add TLS variants of the TIBCO EMS and JMS TIBCO EMS connector examples [#10861](https://github.com/vdesabou/kafka-docker-playground/issues/10861)
- 👾🔐 Add SMF over TLS variants of the Solace and JMS Solace connector examples [#10860](https://github.com/vdesabou/kafka-docker-playground/issues/10860)
- 👾🪪 Add Connect REST API example with mTLS and basic auth, and basic auth support in the CLI [#10858](https://github.com/vdesabou/kafka-docker-playground/issues/10858)
- 👾🪪 Add mTLS example with one certificate per connector (consumer.override.ssl.keystore) [#10855](https://github.com/vdesabou/kafka-docker-playground/issues/10855)
- 👾🔐 Add HEC over HTTPS variant of the Splunk Sink connector example [#10854](https://github.com/vdesabou/kafka-docker-playground/issues/10854)
- 👾🔐 Add TLS, mTLS and basic auth variants of the HTTP V2, Elasticsearch and Debezium MySQL/MariaDB connector examples [#10852](https://github.com/vdesabou/kafka-docker-playground/issues/10852)
- 🧠📚 connector plugins: docs rewrite and --connector-plugin refuses a version [#10850](https://github.com/vdesabou/kafka-docker-playground/issues/10850)
- 🧠🔢 playground run --connector-extra-version and playground connector set-plugin-version: several versions of a connector plugin on one worker (KIP-891) [#10842](https://github.com/vdesabou/kafka-docker-playground/issues/10842)
- 👾🔢 Add several versions of a connector plugin on one worker (KIP-891) example, plugin version in playground connector status [#10840](https://github.com/vdesabou/kafka-docker-playground/issues/10840)
- 👾🌊 Add Kafka Streams rebalance protocol (KIP-1071) example, playground streams group and group-config [#10831](https://github.com/vdesabou/kafka-docker-playground/issues/10831)
- 🧠💱 playground broker transactions force-terminate (KIP-939), and why a two-phase commit example is not possible yet [#10830](https://github.com/vdesabou/kafka-docker-playground/issues/10830)
- 👾🔏 Add HTTP V2 Sink Fully Managed Connector CSFLE and CSPE example [#10827](https://github.com/vdesabou/kafka-docker-playground/issues/10827)
- 👾🔐 Add HTTP Sink connector CSFLE and CSPE examples [#10822](https://github.com/vdesabou/kafka-docker-playground/issues/10822)
- 👾🔀 Add Confluent Cloud client switchover example (Confluent Cloud Gateway) [#10796](https://github.com/vdesabou/kafka-docker-playground/issues/10796)
- 👾🏷️ Add Confluent Cloud Stream Catalog example (schema field tags, business metadata) [#10795](https://github.com/vdesabou/kafka-docker-playground/issues/10795)
- 👾🤝 Add Confluent Cloud Stream Sharing example [#10794](https://github.com/vdesabou/kafka-docker-playground/issues/10794)
- 👾🧊 Add Confluent Cloud Tableflow example [#10793](https://github.com/vdesabou/kafka-docker-playground/issues/10793)
- 👾🔒 Add FIPS 140-3 example (Confluent Server and KRaft controllers) [#10789](https://github.com/vdesabou/kafka-docker-playground/issues/10789)
- 🧠🎯 run-tests.sh: re-run a CI test only when what it runs changed (per-script fingerprint) [#10787](https://github.com/vdesabou/kafka-docker-playground/issues/10787)
- 👾🛡️ Add Confluent Gateway example and topic produce|consume --bootstrap-server [#10785](https://github.com/vdesabou/kafka-docker-playground/issues/10785)
- 🧠🚑 kdp-ci-fix skill in the repository [#10778](https://github.com/vdesabou/kafka-docker-playground/issues/10778)
- 🧠🔎 Agent docs check: quoted flags, imported subcommands, family table, AGENTS.md [#10776](https://github.com/vdesabou/kafka-docker-playground/issues/10776)
- 🧠📚 Slimmer CLAUDE.md, AGENTS.md for other agents, docs for every skill [#10774](https://github.com/vdesabou/kafka-docker-playground/issues/10774)
- 🧠🤖 Claude Code guardrails: hooks, agent mode of the CLI, agent docs check [#10772](https://github.com/vdesabou/kafka-docker-playground/issues/10772)
- 👾🔐 Add Control Center SSO (OIDC with Keycloak) example [#10746](https://github.com/vdesabou/kafka-docker-playground/issues/10746)
- 👾🔐 Add Oracle JDBC sink, Oracle 21 JDBC and Oracle 21 CDC examples with Kerberos authentication [#10744](https://github.com/vdesabou/kafka-docker-playground/issues/10744)
- 👾🔐 Add JDBC MariaDB source and sink examples with Kerberos authentication [#10742](https://github.com/vdesabou/kafka-docker-playground/issues/10742)
- 👾🔐 Add Elasticsearch sink example with Kerberos authentication [#10740](https://github.com/vdesabou/kafka-docker-playground/issues/10740)
- 👾🚨 Add Control Center alerts example and playground control-center alerts [#10737](https://github.com/vdesabou/kafka-docker-playground/issues/10737)
- 👾🔐 Add JDBC SQL Server sink and Debezium SQL Server examples with Kerberos authentication [#10735](https://github.com/vdesabou/kafka-docker-playground/issues/10735)
- 👾🪣 Add Azure Blob Storage Sink and Source examples with Azurite (no Azure account) [#10731](https://github.com/vdesabou/kafka-docker-playground/issues/10731)
- 🧠📜 container logs --no-follow: read the whole log into a pipe or a file [#10727](https://github.com/vdesabou/kafka-docker-playground/issues/10727)
- 👾🔐 Add JDBC SQL Server source example with Kerberos authentication [#10725](https://github.com/vdesabou/kafka-docker-playground/issues/10725)
- 👾🚦 Add connection limits and connection rate quotas example and playground quota --ip [#10723](https://github.com/vdesabou/kafka-docker-playground/issues/10723)
- 👾🔄 Add consumer rebalance protocol (KIP-848) example and playground consumer-group consume [#10721](https://github.com/vdesabou/kafka-docker-playground/issues/10721)
- 👾🗳️ Add Eligible Leader Replicas (KIP-966) example and playground broker feature [#10719](https://github.com/vdesabou/kafka-docker-playground/issues/10719)
- 👾⚖️ Add Self-Balancing Clusters example and playground broker balancer / broker remove [#10717](https://github.com/vdesabou/kafka-docker-playground/issues/10717)
- 👾🔐 Add Debezium PostgreSQL source example with Kerberos authentication [#10715](https://github.com/vdesabou/kafka-docker-playground/issues/10715)
- 👾🔐 Add JDBC PostgreSQL source and sink examples with Kerberos authentication [#10713](https://github.com/vdesabou/kafka-docker-playground/issues/10713)
- 🧹☕ Remove the -Ddynamic.worker.config.file=/dev/null workaround of CP 7.8.0/7.8.1 [#10711](https://github.com/vdesabou/kafka-docker-playground/issues/10711)
- 👾🔗 Add bidirectional and source-initiated cluster link examples and playground cluster-link command [#10709](https://github.com/vdesabou/kafka-docker-playground/issues/10709)

##### 🐛 Bugs

- 🐛💰 ccloud costs-history: Error: Exceeded rate limit at the end of ccloud examples [#11148](https://github.com/vdesabou/kafka-docker-playground/issues/11148)
- 🐛🛠️ repro bootstrap fails on a file name with a space and reports 0 reproduction models available [#11140](https://github.com/vdesabou/kafka-docker-playground/issues/11140)
- 🐛📦 container set-environment-variables --env "NAME=value" breaks every later call [#11136](https://github.com/vdesabou/kafka-docker-playground/issues/11136)
- 🐛💬 Run the MQTT Proxy example in CI with the last 7.9 proxy release [#11129](https://github.com/vdesabou/kafka-docker-playground/issues/11129)
- 🐛🦭 connect-worker-health: the latency rule misses the restarted worker on podman (new IP) [#11127](https://github.com/vdesabou/kafka-docker-playground/issues/11127)
- 🐛📥 Maven Central 429 Too Many Requests fails CI downloads: fall back to its Google mirror [#11120](https://github.com/vdesabou/kafka-docker-playground/issues/11120)
- 🐛⏸️ connector offsets alter|reset resumes a PAUSED connector, and lab of a source created STOPPED [#11109](https://github.com/vdesabou/kafka-docker-playground/issues/11109)
- 🐛🎲 topic produce: a regex in arg.properties stops at "generating value data..." without an error [#11097](https://github.com/vdesabou/kafka-docker-playground/issues/11097)
- 🐛🔐 firebase examples: Realtime Database can be left publicly readable and writable [#11091](https://github.com/vdesabou/kafka-docker-playground/issues/11091)
- 🐛🔥 get-ci-result: a job whose name GitHub truncated is reported as stale [#11082](https://github.com/vdesabou/kafka-docker-playground/issues/11082)
- 🐛❄️ jdbc-snowflake-sink example: outdated caveats, timestamps written shifted without a UTC session time zone [#11075](https://github.com/vdesabou/kafka-docker-playground/issues/11075)
- 🐛❄️ jdbc-snowflake-source example: outdated caveats (TIMESTAMPTZ, CP 8) and rows re-sent without a UTC session time zone [#11072](https://github.com/vdesabou/kafka-docker-playground/issues/11072)
- 🐛📤 playground topic produce generates invalid json schema records (formats, bounds, oneOf, --no-null, Connect annotations) [#11066](https://github.com/vdesabou/kafka-docker-playground/issues/11066)
- 🐛📤 playground topic produce generates invalid protobuf records (maps, oneof, bytes, well-known types, imports) [#11064](https://github.com/vdesabou/kafka-docker-playground/issues/11064)
- 🐛⚙️ CI: targeted runs publish no result since download-artifact v8, fixed tests get their 🔥 issue back [#11052](https://github.com/vdesabou/kafka-docker-playground/issues/11052)
- 🧹🌐 ccloud/haproxy: generic SNI passthrough, runnable again and tested in CI [#11037](https://github.com/vdesabou/kafka-docker-playground/issues/11037)
- 🐛🔐 connect-config-providers: the REST API masks the ${…} references, the check of the example never passes in CI [#11035](https://github.com/vdesabou/kafka-docker-playground/issues/11035)
- 🐛📥 examples: a failed wget -q download ends the example without any message [#11032](https://github.com/vdesabou/kafka-docker-playground/issues/11032)
- 🐛☸️ cfk: no Service for an extra pod whose compose ports are not indented under ports: (connect-neo4j-sink) [#11030](https://github.com/vdesabou/kafka-docker-playground/issues/11030)
- 🐛⚖️ auto-data-balancer: the rebalancer moves nothing when the disk has less than 20% free space [#11028](https://github.com/vdesabou/kafka-docker-playground/issues/11028)
- 🐛🐳 SAP HANA examples: saplabs/hanaexpress image tag removed from Docker Hub [#11006](https://github.com/vdesabou/kafka-docker-playground/issues/11006)
- 🐛🧪 academy-intermediate lab: "new orders land in partition 3" checked before the producer sees the new partitions [#11002](https://github.com/vdesabou/kafka-docker-playground/issues/11002)
- 🐛🔑 tools cert convert: the private key can't be copied on Linux (Permission denied), still logged ✅ [#10999](https://github.com/vdesabou/kafka-docker-playground/issues/10999)
- 🐛❄️ snowflake-sink-proxy.sh fails with connector 4.4.0+: jvm.proxy.\* renamed to snowflake.https.proxy.\* [#10983](https://github.com/vdesabou/kafka-docker-playground/issues/10983)
- 🐛🔐 fm-salesforce-bulkapi-source: log in with the JWT bearer flow [#10975](https://github.com/vdesabou/kafka-docker-playground/issues/10975)
- 🐛🔑 pem-keystores: connect.key not readable by the connect container on Linux (Permission denied) [#10967](https://github.com/vdesabou/kafka-docker-playground/issues/10967)
- 🐛🔐 Salesforce JWT examples fail instead of being skipped when CI can't download the keystore [#10966](https://github.com/vdesabou/kafka-docker-playground/issues/10966)
- 🐛☁️ custom-connector-connect-aws-s3-sink: the AWS skip fails in the cleanup trap (--connector requires an argument) [#10965](https://github.com/vdesabou/kafka-docker-playground/issues/10965)
- 🐛☁️ CI fails every job when its AWS OIDC login is not configured [#10960](https://github.com/vdesabou/kafka-docker-playground/issues/10960)
- 🐛🔐 tiered-storage-with-aws: the broker gets no AWS session token (InvalidAccessKeyId with short-lived credentials) [#10937](https://github.com/vdesabou/kafka-docker-playground/issues/10937)
- 🐛🔐 aws: the session token of a named profile in \~/.aws/credentials is ignored (InvalidClientTokenId) [#10919](https://github.com/vdesabou/kafka-docker-playground/issues/10919)
- 🐛☸️ TLS variants of the Cassandra, Redis, Splunk and Debezium MySQL examples fail on CFK [#10895](https://github.com/vdesabou/kafka-docker-playground/issues/10895)
- 🐛🧹 Cloud resources are left running when an example fails without a terminal: the cleanup stops at 'Continue (y/n)?' [#10873](https://github.com/vdesabou/kafka-docker-playground/issues/10873)
- 🐛🖥️ TIBCO EMS examples marked as not working on ARM64: the tibbase image is built for the wrong platform [#10864](https://github.com/vdesabou/kafka-docker-playground/issues/10864)
- 🐛☸️ http\_plugin\_versions.sh fails on CFK: the extra plugin version (KIP-891) is not installed in the connect pod [#10848](https://github.com/vdesabou/kafka-docker-playground/issues/10848)
- 🐛🔒 other/fips fails on Linux: openssl s\_client cannot read client.key (Permission denied) [#10846](https://github.com/vdesabou/kafka-docker-playground/issues/10846)
- 🐛🧂 sasl-scram (KRaft): create the SCRAM users when the storage is formatted, not after the startup [#10833](https://github.com/vdesabou/kafka-docker-playground/issues/10833)
- 🐛🚨 Control Center alerts can't fire in the environments: CONFIG\_PATH of the Prometheus and Alertmanager images [#10832](https://github.com/vdesabou/kafka-docker-playground/issues/10832)
- 🐛🛑 playground stop removes the containers of another checkout (same compose project plaintext) [#10825](https://github.com/vdesabou/kafka-docker-playground/issues/10825)
- 🐛☸️ Azurite examples of Azure Blob Storage fail on CFK: azurite does not start and playground storage cannot reach it [#10820](https://github.com/vdesabou/kafka-docker-playground/issues/10820)
- 🐛🦭 a broker restarted in a loop by podman is not reported: "no broker is running: broker is restarting" never printed [#10804](https://github.com/vdesabou/kafka-docker-playground/issues/10804)
- 🐛☸️ CFK Kerberos: reverse lookups answer `<name>`.confluent.svc.cluster.local (Oracle, Elasticsearch), the Samba AD examples cannot run [#10798](https://github.com/vdesabou/kafka-docker-playground/issues/10798)
- 🐛🧂 playground broker scram list: mechanisms printed in the broker's order, not stable (academy-security.sh fails) [#10792](https://github.com/vdesabou/kafka-docker-playground/issues/10792)
- 🐛🔐 Elasticsearch Kerberos example fails on podman: the connector asks for HTTP/elasticsearch (reverse DNS short name), not in the KDC [#10783](https://github.com/vdesabou/kafka-docker-playground/issues/10783)
- 🐛☸️ CFK: compose hostnames with a domain do not resolve, tcp+udp ports clash, entrypoint / command items are split on ';' [#10781](https://github.com/vdesabou/kafka-docker-playground/issues/10781)
- 🐛☸️ CFK drops the named volumes of the compose override: the Kerberos examples cannot share keytabs and ticket caches between pods [#10770](https://github.com/vdesabou/kafka-docker-playground/issues/10770)
- 🐛🔐 wait\_for\_datagen\_connector\_to\_inject\_data never sees the tasks finish on 2way-ssl (plain http curl on the Connect REST API) [#10768](https://github.com/vdesabou/kafka-docker-playground/issues/10768)
- 🐛🧑‍🎓 academy-areas.sh lab exceeds the 60 min limit of a CI script on podman: split it by support area [#10764](https://github.com/vdesabou/kafka-docker-playground/issues/10764)
- 🐛☸️ container change-jdk on CFK with podman: k3d cannot find the image it built (localhost/ prefix) [#10763](https://github.com/vdesabou/kafka-docker-playground/issues/10763)
- 🐛🔐 Oracle 21 Kerberos examples write sqlnet.ora where Oracle 21c does not read it (read-only Oracle home) [#10762](https://github.com/vdesabou/kafka-docker-playground/issues/10762)
- 🐛⚖️ Self-Balancing on sasl-plain, sasl-scram, sasl-ssl and 2way-ssl: controllers without the listener of the brokers [#10748](https://github.com/vdesabou/kafka-docker-playground/issues/10748)
- 🐛🎛️ KRaft controllers: inter.broker.listener.name is a listener the brokers do not have [#10733](https://github.com/vdesabou/kafka-docker-playground/issues/10733)
- 🐛🔐 Oracle Kerberos examples are skipped in CI: switch the worker to JDK 21 instead of exit 111 [#10728](https://github.com/vdesabou/kafka-docker-playground/issues/10728)
- 🐛📤 playground topic produce not generating enum data with protobuf [#6391](https://github.com/vdesabou/kafka-docker-playground/issues/6391)

## November 2026
##### 🌟 Enhancements

- 👾📡 Add client metrics (KIP-714) example and playground client-metrics command [#10706](https://github.com/vdesabou/kafka-docker-playground/issues/10706)
- 👾🎟️ Add delegation tokens example and playground broker delegation-token command [#10704](https://github.com/vdesabou/kafka-docker-playground/issues/10704)
- 👾🗂️ Add RBAC Cluster Registry example and playground rbac cluster-registry command [#10702](https://github.com/vdesabou/kafka-docker-playground/issues/10702)
- 👾💾 Add Tiered Storage with MinIO example [#10700](https://github.com/vdesabou/kafka-docker-playground/issues/10700)
- 🧠☁️ analyze logs: report Tiered Storage upload failures (INFO lines of the broker) [#10698](https://github.com/vdesabou/kafka-docker-playground/issues/10698)
- 👾📜 Add Schema Registry migration rules and CSFLE with a local KMS examples [#10696](https://github.com/vdesabou/kafka-docker-playground/issues/10696)
- 👾🔐 Add Oracle JDBC and CDC source examples with Kerberos authentication [#10692](https://github.com/vdesabou/kafka-docker-playground/issues/10692)
- 🧹🗑️ Remove the AMPS and Marketo source examples: their connectors are no longer on Confluent Hub [#10690](https://github.com/vdesabou/kafka-docker-playground/issues/10690)
- 🧹🔌 Get connector versions from the Confluent Hub API instead of the kafka-docker-playground-connect README [#10688](https://github.com/vdesabou/kafka-docker-playground/issues/10688)
- 👾🌍 Add Multi-Region Clusters example and topic create --replica-placement [#10686](https://github.com/vdesabou/kafka-docker-playground/issues/10686)
- 👾📬 Add Queues for Kafka (share groups) example and playground share-group command [#10684](https://github.com/vdesabou/kafka-docker-playground/issues/10684)
- 👾📈 Add New Relic Metrics Sink Fully Managed Connector example [#10681](https://github.com/vdesabou/kafka-docker-playground/issues/10681)
- 🧠🕹️ playground run menu: esc keeps values, help per entry, keys, colors [#10677](https://github.com/vdesabou/kafka-docker-playground/issues/10677)
- 🧠📨 playground mq put|get|wait: send, browse and count the messages of IBM MQ, RabbitMQ, MQTT, ActiveMQ and Solace [#10649](https://github.com/vdesabou/kafka-docker-playground/issues/10649)
- 🧠🚧 debug block-traffic --both-ways, --duration and --isolate: symmetric partitions, a cut that heals by itself, one container cut from all the others [#10647](https://github.com/vdesabou/kafka-docker-playground/issues/10647)
- 🧠🕰️ connector history --with-logs and a session log of the playground actions: what happened first, in one list [#10645](https://github.com/vdesabou/kafka-docker-playground/issues/10645)
- 🧠🔼 connector upgrade-check: can this connector config be upgraded to version Y (and to CP 8)? A verdict in one call [#10642](https://github.com/vdesabou/kafka-docker-playground/issues/10642)
- 🧠🪣 playground storage ls|cat|wait-for-objects: the objects of the S3 / GCS / Azure / HDFS / SFTP sinks, and connector reconcile on them [#10636](https://github.com/vdesabou/kafka-docker-playground/issues/10636)
- 🧠🧪 connector lint: best-practice warnings on a connector config (no DLQ, replication factors, overrides, converters, secrets) [#10635](https://github.com/vdesabou/kafka-docker-playground/issues/10635)
- 🧠📚 Academy: 4 intermediate exercises, playground topic add-partitions, and offsets alter|reset leave a STOPPED connector stopped [#10632](https://github.com/vdesabou/kafka-docker-playground/issues/10632)
- 🧠📚 secrets deep dive: moving from exported variables in \~/.zshrc to playground secrets [#10607](https://github.com/vdesabou/kafka-docker-playground/issues/10607)
- 🧠🌤️ account ccloud check: verify the environment, clusters and API keys of the secrets profile [#10605](https://github.com/vdesabou/kafka-docker-playground/issues/10605)
- 🧠🩺 playground run checks the account of the example before starting it (fail fast) [#10579](https://github.com/vdesabou/kafka-docker-playground/issues/10579)
- 🧠☁️ playground account for the SaaS examples: Zendesk, Jira, Marketo, ClickHouse, Couchbase, MongoDB Atlas, PagerDuty [#10577](https://github.com/vdesabou/kafka-docker-playground/issues/10577)
- 🧠☁️ playground account databricks: SQL warehouse, token and staging bucket of the Databricks examples, and check [#10572](https://github.com/vdesabou/kafka-docker-playground/issues/10572)
- 🧠☁️ playground account servicenow: wake up, validate and check the developer instance of the ServiceNow examples [#10570](https://github.com/vdesabou/kafka-docker-playground/issues/10570)
- 🧠☁️ playground account aws: validate the AWS credentials of the AWS examples, assume-role setup, and check [#10568](https://github.com/vdesabou/kafka-docker-playground/issues/10568)
- 🧠❄️ playground account snowflake: validate and check the login of the Snowflake examples [#10566](https://github.com/vdesabou/kafka-docker-playground/issues/10566)
- 🧠☁️ playground account azure: service principal for the Azure examples, and check [#10564](https://github.com/vdesabou/kafka-docker-playground/issues/10564)
- 🧠🌤️ Move playground ccloud setup under playground account [#10562](https://github.com/vdesabou/kafka-docker-playground/issues/10562)
- 🧠☁️ playground account: set up and check the GCP project of the GCP examples (and Salesforce moved under it) [#10560](https://github.com/vdesabou/kafka-docker-playground/issues/10560)
- 🧠👾 Examples page: the explorer as the entry point of the website, with the badges of the full list [#10540](https://github.com/vdesabou/kafka-docker-playground/issues/10540)
- 🧠🧭 Examples explorer: every example with its playground run command, on the website and with find-example --browse [#10538](https://github.com/vdesabou/kafka-docker-playground/issues/10538)
- 🧠🐿️ repro bootstrap --pipeline-step flink, playground flink table-ddl [#10536](https://github.com/vdesabou/kafka-docker-playground/issues/10536)
- 🧠🔗 repro bootstrap --pipeline: reliable pipelines, pipeline builder page, connector flow [#10534](https://github.com/vdesabou/kafka-docker-playground/issues/10534)
- 🧠📤 topic produce: --rate, --duration, --background, --status and --stop for steady background traffic [#10532](https://github.com/vdesabou/kafka-docker-playground/issues/10532)
- 🧠💥 debug dns and debug resources: break the name resolution, limit cpu and memory, fill a disk [#10530](https://github.com/vdesabou/kafka-docker-playground/issues/10530)
- 🧠🧮 connector reconcile: exit 2 when it could not compare, asserted in 8 examples [#10523](https://github.com/vdesabou/kafka-docker-playground/issues/10523)
- 🧠📰 ccloud-changelog: search the Confluent Cloud release notes (RSS feed) by date, connector, category [#10521](https://github.com/vdesabou/kafka-docker-playground/issues/10521)
- 🧠⏰ debug clock: shift the clock of a container (libfaketime) to reproduce expiries, time based partitioning and clock skew [#10518](https://github.com/vdesabou/kafka-docker-playground/issues/10518)
- 🧠🧮 connector reconcile: compare the records of the topic with the rows of the table (lost, duplicated, different) [#10514](https://github.com/vdesabou/kafka-docker-playground/issues/10514)
- 🧠💸 Weekly cloud cost reminder [#10512](https://github.com/vdesabou/kafka-docker-playground/issues/10512)
- 🧠🔔 Notify when a local environment is forgotten running [#10510](https://github.com/vdesabou/kafka-docker-playground/issues/10510)
- 🧠🎫 Kerberos ticket expiry example and analyze logs causes [#10491](https://github.com/vdesabou/kafka-docker-playground/issues/10491)
- 🧠📚 One docs page for cleanup and scheduled jobs [#10485](https://github.com/vdesabou/kafka-docker-playground/issues/10485)
- ⭐☸️ CFK day-2: KRaft migration, SASL\_SSL and scale out examples [#10481](https://github.com/vdesabou/kafka-docker-playground/issues/10481)
- 🧠🧽 Weekly docker-cleanup: old CP images, dangling images, build cache [#10479](https://github.com/vdesabou/kafka-docker-playground/issues/10479)
- 🧠📚 ksqlDB deep dive and lab, ksqldb wait waits for source tables [#10476](https://github.com/vdesabou/kafka-docker-playground/issues/10476)
- 🧠⏰ Scheduled jobs: nightly cleanup of AWS/GCP/Azure and ec2 auto-stop [#10475](https://github.com/vdesabou/kafka-docker-playground/issues/10475)
- ⭐☸️ CFK day-2 operations: playground cfk commands and examples (CP upgrade, operator upgrade) [#10468](https://github.com/vdesabou/kafka-docker-playground/issues/10468)
- ⭐🅰️ cp-ansible day-2 operations: playground ansible commands and examples (upgrade, security, scale out) [#10455](https://github.com/vdesabou/kafka-docker-playground/issues/10455)
- 🧠☁️ Codespaces: podman 5 ready for playground switch-podman, plus python3 and the Confluent CLI [#10454](https://github.com/vdesabou/kafka-docker-playground/issues/10454)
- ⭐🅰️ cp-ansible environment: Confluent Platform deployed by the cp-ansible playbooks (--environment ansible) [#10445](https://github.com/vdesabou/kafka-docker-playground/issues/10445)
- 🧠🧰 analyze watch: heap dumps, flight recordings, captures, XStream reports, GC logs and thread dumps get their own analyzer [#10402](https://github.com/vdesabou/kafka-docker-playground/issues/10402)
- 🧠👀 analyze watch: analyze the logs downloaded in \~/Downloads automatically [#10400](https://github.com/vdesabou/kafka-docker-playground/issues/10400)
- 🧠🍺 install.sh: offer to install Homebrew on macOS when it is missing [#10388](https://github.com/vdesabou/kafka-docker-playground/issues/10388)
- 🧠☁️ ccloud setup: store the profile with playground secrets set [#10377](https://github.com/vdesabou/kafka-docker-playground/issues/10377)
- 🧠🌙 playground cloud-resources nightly-cleanup: delete what your examples left in Confluent Cloud, every night [#10361](https://github.com/vdesabou/kafka-docker-playground/issues/10361)
- 🧠🌤️ Use the per-cloud cluster of the cloud an example requires [#10360](https://github.com/vdesabou/kafka-docker-playground/issues/10360)
- 🧠🏗️ ccloud setup: regions from the profile, opt-in Databricks cluster [#10358](https://github.com/vdesabou/kafka-docker-playground/issues/10358)
- 🧠📖 analyze logs: What happened timeline, selectable text and drag to pick the period [#10354](https://github.com/vdesabou/kafka-docker-playground/issues/10354)
- 🧠🏎️ analyze logs: read the logs with mawk when it is installed, 2.5x faster on macOS [#10337](https://github.com/vdesabou/kafka-docker-playground/issues/10337)
- 🧠🏗️ playground ccloud setup: your own environment and clusters, stored in a secrets profile [#10335](https://github.com/vdesabou/kafka-docker-playground/issues/10335)
- 🧠🧹 cloud-resources cleanup: sweep the whole Confluent Cloud organization [#10333](https://github.com/vdesabou/kafka-docker-playground/issues/10333)
- 🧠🔑 No service account just for the Schema Registry API key [#10331](https://github.com/vdesabou/kafka-docker-playground/issues/10331)
- 🧠🌤️ playground cloud-resources ccloud list: what is still running for you, org-wide [#10329](https://github.com/vdesabou/kafka-docker-playground/issues/10329)
- 🧠⚡ Cache Confluent Cloud configs per cluster [#10327](https://github.com/vdesabou/kafka-docker-playground/issues/10327)
- 🧠📚 docs: validate a hotfix image from engineering, recipe + lab [#10325](https://github.com/vdesabou/kafka-docker-playground/issues/10325)
- 🧠📚 docs: Confluent Cloud connectivity, a client-side checklist in the network deep dive [#10322](https://github.com/vdesabou/kafka-docker-playground/issues/10322)
- 👾🪪 Add mTLS principal mapping example: a certificate renewal breaks the ACLs [#10321](https://github.com/vdesabou/kafka-docker-playground/issues/10321)
- 🧠🐳 remove-cp-docker-images: summary table, --all, --keep-latest-patch, --older-than, --dry-run, fzf selection [#10313](https://github.com/vdesabou/kafka-docker-playground/issues/10313)
- 👾⬆️ Upgrade playground to default CP 8.4.1 [#10310](https://github.com/vdesabou/kafka-docker-playground/issues/10310)
- 🧠🧵 analyze logs: thread dumps analyzed in the report, broker signals, cluster layout, and a Share button on every report [#10302](https://github.com/vdesabou/kafka-docker-playground/issues/10302)
- 🧠🐳 analyze logs: a container image, with nothing installed but Docker [#10291](https://github.com/vdesabou/kafka-docker-playground/issues/10291)
- 🧠📦 repro export: a README.md at the top of the bundle (install the playground in one command, import, run, then the hand-off report) [#10249](https://github.com/vdesabou/kafka-docker-playground/issues/10249)
- 🧠📚 docs: kdp-kb-review skill can create KB articles [#10197](https://github.com/vdesabou/kafka-docker-playground/issues/10197)
- 🧠📊 --enable-jmx-grafana with mdc-plaintext, remove monitoring-demo and monitoring-cluster-linking [#10194](https://github.com/vdesabou/kafka-docker-playground/issues/10194)
- 🧹📦 Remove 7 obsolete untested examples [#10189](https://github.com/vdesabou/kafka-docker-playground/issues/10189)
- 🧠☁️ Add playground codespace commands, like playground ec2 [#10188](https://github.com/vdesabou/kafka-docker-playground/issues/10188)
- 🧠📚 Add an Open in GitHub Codespaces button: devcontainer + docs [#10180](https://github.com/vdesabou/kafka-docker-playground/issues/10180)
- 🧠⚡ Add a one-line installer: curl -fsSL https://kafka-docker-playground.io/install.sh | bash [#10178](https://github.com/vdesabou/kafka-docker-playground/issues/10178)
- 🧠📚 Organize the Content page by area, like Start from your area [#10174](https://github.com/vdesabou/kafka-docker-playground/issues/10174)
- 👾🔰 Add Explicit Topic-Subject Associations example [#10172](https://github.com/vdesabou/kafka-docker-playground/issues/10172)
- 🐛⏳ analyze logs: JSON lines dumps saved as .log missed errors and took 10 min (streamed conversion, progress bar and live report page) [#10147](https://github.com/vdesabou/kafka-docker-playground/issues/10147)
- 🧠🔭 analyze logs: overview of what the logs contain when no record is found (period, levels, top messages, what to ask for next) [#10142](https://github.com/vdesabou/kafka-docker-playground/issues/10142)
- 🧠🧰 analyze logs: read CSV exports of log events (Kibana / OpenSearch Discover, Splunk, Datadog, Grafana) [#10140](https://github.com/vdesabou/kafka-docker-playground/issues/10140)
- 🧠☕ --client-version: TAB completion with the versions of the client the example builds [#10138](https://github.com/vdesabou/kafka-docker-playground/issues/10138)
- 🧠🧰 analyze logs: read the logs of every Kafka client (librdkafka, Python, Go, .NET, JavaScript, Rust) [#10136](https://github.com/vdesabou/kafka-docker-playground/issues/10136)
- ⭐🔐 New environment rbac-oauth: RBAC with OAuth / OIDC, MDS with Keycloak [#10134](https://github.com/vdesabou/kafka-docker-playground/issues/10134)
- 🧠🌊 --sample kafka\_streams, Kafka Streams in the reports gallery and the logs deep dive [#10132](https://github.com/vdesabou/kafka-docker-playground/issues/10132)
- 🧠🌊 playground streams status + Kafka Streams view in analyze logs [#10130](https://github.com/vdesabou/kafka-docker-playground/issues/10130)
- 👾🌊 Kafka Streams examples: windowed, join, eos and serde-errors scenarios [#10125](https://github.com/vdesabou/kafka-docker-playground/issues/10125)
- 👾🌊 Kafka Streams example, and playground run --client-version for the customer's client version [#10114](https://github.com/vdesabou/kafka-docker-playground/issues/10114)
- 🧹🐚 Modernize the KafkaJS client examples [#10111](https://github.com/vdesabou/kafka-docker-playground/issues/10111)
- 👾🧩 Add Java, C, Go, Python and JavaScript client examples (onprem and Confluent Cloud) [#10109](https://github.com/vdesabou/kafka-docker-playground/issues/10109)
- 👾🦀 Add Rust client example with Confluent Cloud [#10101](https://github.com/vdesabou/kafka-docker-playground/issues/10101)
- 👾🦀 Add Rust client example [#10098](https://github.com/vdesabou/kafka-docker-playground/issues/10098)
- 🧠🔍 find-example --category security|broker|cfk|client: topic categories across folders [#10095](https://github.com/vdesabou/kafka-docker-playground/issues/10095)
- 🧠📚 Add "start from your area" entry pages: brokers, schemas, platform and security [#10091](https://github.com/vdesabou/kafka-docker-playground/issues/10091)
- 👾🪝 Add Webhook Source Fully Managed Connector example [#10087](https://github.com/vdesabou/kafka-docker-playground/issues/10087)
- 🧠🐿️ playground flink sql|list-jobs|cancel on Confluent Cloud statements (--environment ccloud) + ccloud/flink-sql-kafka example [#10045](https://github.com/vdesabou/kafka-docker-playground/issues/10045)
- 🧠🚦 New example other/rbac-centralized-acls: MDS centralized ACLs with RBAC [#10043](https://github.com/vdesabou/kafka-docker-playground/issues/10043)
- ⭐🔐 New environment sasl-oauthbearer: SASL/OAUTHBEARER (OAuth / OIDC) with Keycloak [#10041](https://github.com/vdesabou/kafka-docker-playground/issues/10041)
- 🧠🧬 playground topic check-format: the format of each record of a topic and the converter to use [#10039](https://github.com/vdesabou/kafka-docker-playground/issues/10039)
- 🧠🔬 playground topic dump-log: the batches of a partition on disk, producers, transactions and open transactions [#10036](https://github.com/vdesabou/kafka-docker-playground/issues/10036)
- 🧹🚇 get\_ngrok\_url helper: one tunnel wait with a timeout instead of 81 copies of an endless loop [#10034](https://github.com/vdesabou/kafka-docker-playground/issues/10034)
- 🧠🔑 connector-plugin config-key --since-version: search upstream Debezium releases when Confluent Hub has none with the key [#10032](https://github.com/vdesabou/kafka-docker-playground/issues/10032)
- 🧠🔐 playground tools cert create|inspect|convert: explain and convert certificates, fix certs-create [#10030](https://github.com/vdesabou/kafka-docker-playground/issues/10030)
- 🧠🌐 playground tools http-server set-response|reset|requests: drive the httpserver of the http examples [#10028](https://github.com/vdesabou/kafka-docker-playground/issues/10028)
- 🧠🔍 playground db cdc-check: are the CDC prerequisites of the database met? (and drop the no-op XStream ARCHIVELOG block) [#10026](https://github.com/vdesabou/kafka-docker-playground/issues/10026)
- 🧠🛢️ playground db sql and db wait-for-rows: run SQL in the database of the example, wait for a sink to write rows [#10023](https://github.com/vdesabou/kafka-docker-playground/issues/10023)
- 🐛🔌 playground connector commands: review fixes (bugs, consistency, --json, benchmark accuracy) [#10011](https://github.com/vdesabou/kafka-docker-playground/issues/10011)
- 🧠🕐 analyze logs: show the period the logs cover, and warn when the window is too short [#10008](https://github.com/vdesabou/kafka-docker-playground/issues/10008)
- 🧠🎚️ analyze logs: the level, connector and period filters drive the whole HTML report [#10006](https://github.com/vdesabou/kafka-docker-playground/issues/10006)
- 🐛🖥️ Kafka commands: get-jmx-metrics, get-docker-compose, quota and broker fixes and improvements [#10002](https://github.com/vdesabou/kafka-docker-playground/issues/10002)
- 🧠👨‍🦳 cfk: ZooKeeper mode (Zookeeper CR) for CP < 8 [#10000](https://github.com/vdesabou/kafka-docker-playground/issues/10000)
- 🧠🗳️ playground run --enable-multiple-controllers: 3 KRaft controllers or 3 ZooKeeper nodes [#9996](https://github.com/vdesabou/kafka-docker-playground/issues/9996)
- 🧠🪄 kdp Alfred workflow: kdp how `<question>` finds the command (find-command) [#9992](https://github.com/vdesabou/kafka-docker-playground/issues/9992)
- 🧠📚 Slim CLAUDE.md into on-demand skills and add playground find-command [#9989](https://github.com/vdesabou/kafka-docker-playground/issues/9989)
- 👾💳 Add Stripe Source Fully Managed Connector example [#9971](https://github.com/vdesabou/kafka-docker-playground/issues/9971)
- 🧠🏰 playground run shows the previous runs of the example from the history [#9970](https://github.com/vdesabou/kafka-docker-playground/issues/9970)
- 🧠☁️ move cleanup-cloud-resources under cloud-resources [#9966](https://github.com/vdesabou/kafka-docker-playground/issues/9966)
- 🧠💰 cloud costs reports: the tiles follow the range selected in the cost per day chart [#9964](https://github.com/vdesabou/kafka-docker-playground/issues/9964)
- 🧠📊 Zoomable charts over time in the HTML reports [#9960](https://github.com/vdesabou/kafka-docker-playground/issues/9960)
- 🧹☁️ move ccloud-costs\* under cloud-resources ccloud [#9958](https://github.com/vdesabou/kafka-docker-playground/issues/9958)
- 🧠📚 docs: connector CVE scan report missing from the reports gallery [#9956](https://github.com/vdesabou/kafka-docker-playground/issues/9956)
- 🧠📚 docs: the kdp Alfred workflow in the main features [#9952](https://github.com/vdesabou/kafka-docker-playground/issues/9952)
- 🧠🪄 kdp Alfred workflow: run, re-run, stop an example (says what it stops) [#9949](https://github.com/vdesabou/kafka-docker-playground/issues/9949)
- 🧹🧩 run.sh: one table for the boolean flags [#9948](https://github.com/vdesabou/kafka-docker-playground/issues/9948)
- 🧠📚 docs: screen recording of the kdp Alfred workflow instead of the GIF [#9944](https://github.com/vdesabou/kafka-docker-playground/issues/9944)
- 🧠📚 docs: GIF of the kdp Alfred workflow [#9942](https://github.com/vdesabou/kafka-docker-playground/issues/9942)
- 🧠🪄 kdp Alfred workflow: pickers, running environment, smarter Universal Action, CI check [#9938](https://github.com/vdesabou/kafka-docker-playground/issues/9938)
- 🧠🪄 kdp Alfred workflow: results in the Alfred window, VS Code terminal [#9935](https://github.com/vdesabou/kafka-docker-playground/issues/9935)
- 🧹🌐 open\_url everywhere, get-ci-result --json, prompts without a terminal [#9934](https://github.com/vdesabou/kafka-docker-playground/issues/9934)
- 🧠🧹 cleanup-cloud-resources --dry-run [#9930](https://github.com/vdesabou/kafka-docker-playground/issues/9930)
- 🧠🦭 switch-podman with several podman machines, open urls with xdg-open on Linux [#9929](https://github.com/vdesabou/kafka-docker-playground/issues/9929)
- 🧠🪄 Alfred workflow for the playground CLI (kdp) [#9924](https://github.com/vdesabou/kafka-docker-playground/issues/9924)
- 🧹💀 playground run kills all containers twice: start-environment skips kill-all when no container exists [#9904](https://github.com/vdesabou/kafka-docker-playground/issues/9904)
- 🧠🧭 playground run: failure hints and next steps that fit the example (connector diagnose, ksqlDB, Flink) [#9900](https://github.com/vdesabou/kafka-docker-playground/issues/9900)
- 🧠🧮 playground ksqldb sql|list|describe|wait, ksqlDB examples only use playground commands [#9895](https://github.com/vdesabou/kafka-docker-playground/issues/9895)

##### 🐛 Bugs

- 🐛⛅ other/cli: topic-produce-and-consume.sh loses its Confluent Cloud topics to the cleanup of another CI job running it at the same time [#10662](https://github.com/vdesabou/kafka-docker-playground/issues/10662)
- 🐛🪣 storage cat fails on Linux: the temp files written by the rclone / avro-tools containers belong to root [#10640](https://github.com/vdesabou/kafka-docker-playground/issues/10640)
- 🐛⏳ connector wait gives up on a stale FAILED status right after updating a failed connector [#10629](https://github.com/vdesabou/kafka-docker-playground/issues/10629)
- 🐛☸️ Google Pub/Sub examples can't run on CFK: the connector is not on Confluent Hub [#10628](https://github.com/vdesabou/kafka-docker-playground/issues/10628)
- 🐛🌐 connect-filepulse-source: a GitHub hiccup makes the example install a broken connector zip [#10618](https://github.com/vdesabou/kafka-docker-playground/issues/10618)
- 🐛📚 How it works: fix stale CI, image and environment details [#10614](https://github.com/vdesabou/kafka-docker-playground/issues/10614)
- 🐛☁️ Salesforce streaming examples: retry when another job's Bulk API logout kills the task's session [#10611](https://github.com/vdesabou/kafka-docker-playground/issues/10611)
- 🐛☁️ ccloud: topic list, cleanup and connector logs use the confluent CLI current cluster, which another session can switch [#10603](https://github.com/vdesabou/kafka-docker-playground/issues/10603)
- 🐛🦭 debug resources misses OOM kills on podman (no oom event, exited container refused) [#10601](https://github.com/vdesabou/kafka-docker-playground/issues/10601)
- 🐛❄️ fm-snowflake-sink checks the table before Snowpipe has loaded the rows [#10599](https://github.com/vdesabou/kafka-docker-playground/issues/10599)
- 🐛🩺 playground run exits silently for the connect/connect-couchbase-\* examples [#10597](https://github.com/vdesabou/kafka-docker-playground/issues/10597)
- 🐛☁️ The \*-with-assuming-iam-role.sh AWS examples never assume their role [#10574](https://github.com/vdesabou/kafka-docker-playground/issues/10574)
- 🐛🦭 resource-faults: podman rejects the uid=1000 tmpfs option of the broker log dir [#10556](https://github.com/vdesabou/kafka-docker-playground/issues/10556)
- 🐛🦭 debug resources --cpus has no effect on podman [#10555](https://github.com/vdesabou/kafka-docker-playground/issues/10555)
- 🐛🧭 find-command lab: debug resources now ranks first for "memory issue with connector" [#10554](https://github.com/vdesabou/kafka-docker-playground/issues/10554)
- 🐛⏱️ CI kills the cp-ansible examples after 60 min on podman [#10508](https://github.com/vdesabou/kafka-docker-playground/issues/10508)
- 🐛🧪 deep-dive ansible lab expects the old playbook log line [#10506](https://github.com/vdesabou/kafka-docker-playground/issues/10506)
- 🐛🦭 Codespaces: podman containers have no internet access (FORWARD DROP of docker-in-docker) [#10464](https://github.com/vdesabou/kafka-docker-playground/issues/10464)
- 🐛🦭 ansible environment on podman: the controller uses the docker socket instead of the podman context [#10461](https://github.com/vdesabou/kafka-docker-playground/issues/10461)
- 🐛🧑‍💻 Codespaces: the ansible environment fails without yq (docker yq fallback), install yq [#10459](https://github.com/vdesabou/kafka-docker-playground/issues/10459)
- 🐛🧪 deep-dive lab replication.sh: consumer group offsets check fails when the no active members warning splits the row [#10452](https://github.com/vdesabou/kafka-docker-playground/issues/10452)
- 🐛🛌 ServiceNow wake-up: wait for the REST API when the portal status can't be read or the instance answers 502 [#10442](https://github.com/vdesabou/kafka-docker-playground/issues/10442)
- 🐛👷 CI: ubuntu-26.04 runner image without Ubuntu apt sources, Unable to locate package expect [#10441](https://github.com/vdesabou/kafka-docker-playground/issues/10441)
- 🐛⏱️ aws lambda sink examples fail when Lambda cannot assume the IAM role just created [#10423](https://github.com/vdesabou/kafka-docker-playground/issues/10423)
- 🐛👀 analyze watch ignores dumps, captures and reports on Linux (mktemp: too few X's in template) [#10421](https://github.com/vdesabou/kafka-docker-playground/issues/10421)
- 🐛💯 playground topic get-number-records returns 0 on some Confluent Cloud clusters (kcat 1.7.0: API version not supported) [#10406](https://github.com/vdesabou/kafka-docker-playground/issues/10406)
- 🐛☁️ install.sh: Confluent CLI install fails on Linux when its installer cannot resolve the latest version [#10390](https://github.com/vdesabou/kafka-docker-playground/issues/10390)
- 🐛🧱 databricks delta lake sink examples report SUCCESS when COPY INTO fails [#10375](https://github.com/vdesabou/kafka-docker-playground/issues/10375)
- 🐛🔐 secrets: op backend shows the 1Password sign in popup when OP\_SERVICE\_ACCOUNT\_TOKEN is not exported (launchd, GUI sessions) [#10373](https://github.com/vdesabou/kafka-docker-playground/issues/10373)
- 🐛🧱 databricks delta lake sink examples fail with INSUFFICIENT\_PERMISSIONS on the shared pageviews table [#10371](https://github.com/vdesabou/kafka-docker-playground/issues/10371)
- 🐛🔐 secrets: op backend says 'not signed in to 1Password' with the desktop app integration until op signin is run [#10369](https://github.com/vdesabou/kafka-docker-playground/issues/10369)
- 🐛🏆 analyze logs: Top causes overview ranked by occurrences, not severity [#10364](https://github.com/vdesabou/kafka-docker-playground/issues/10364)
- 🐛🦭 ldap-authorizer-with-ldap-failover: the mounted resolv.conf uses Docker's DNS 127.0.0.11, which podman does not have [#10353](https://github.com/vdesabou/kafka-docker-playground/issues/10353)
- 🐛📥 Vertica examples: the vertica.com client download now redirects to a Rocket Software page [#10351](https://github.com/vdesabou/kafka-docker-playground/issues/10351)
- 🐛🔄 analyze logs: no progress page for a compressed archive under 20 MB of a large bundle [#10318](https://github.com/vdesabou/kafka-docker-playground/issues/10318)
- 🐛🐳 remove-cp-docker-images removes images of running containers and quits on 'n' [#10312](https://github.com/vdesabou/kafka-docker-playground/issues/10312)
- 🐛🔒 analyze logs --sanitize: raw lines in the 📦 share zip, and secrets the sanitizer misses [#10306](https://github.com/vdesabou/kafka-docker-playground/issues/10306)
- 🐛⏱️ container wait-for-connect-rest-api-ready: curls without --max-time can hang for 60 minutes (podman) [#10300](https://github.com/vdesabou/kafka-docker-playground/issues/10300)
- 🐛🧪 deep-dive lab broker.sh: topics with 1 replica go offline when the lab kills broker 3 (\_\_internal\_confluent\_only\_broker\_info, filestream) [#10298](https://github.com/vdesabou/kafka-docker-playground/issues/10298)
- 🐛🦭 ldap-authorizer-with-ldap-failover: podman refuses the bind image (invalid port proto "TCP" in "53/TCP") [#10281](https://github.com/vdesabou/kafka-docker-playground/issues/10281)
- 🐛🧪 deep-dive lab container-logs.sh: root cause rows check fails since the rows have a class per level [#10279](https://github.com/vdesabou/kafka-docker-playground/issues/10279)
- 🐛🧭 find-command: with one specific term, every row containing its stem gets the bonus (working → worker: analyze logs before connector diagnose) [#10277](https://github.com/vdesabou/kafka-docker-playground/issues/10277)
- 🐛🧭 find-command: a page with many rows repeating one word of the question outranks the right command (docker logs → analyze logs) [#10231](https://github.com/vdesabou/kafka-docker-playground/issues/10231)
- 🐛🧮 ksqlDB examples with 2019/2020 event times: the broker deletes the topics of the persistent queries, push queries return nothing [#10230](https://github.com/vdesabou/kafka-docker-playground/issues/10230)
- 🐛☁️ ccloud stop: never destroy a cluster the playground did not create, stop.sh from any folder [#10222](https://github.com/vdesabou/kafka-docker-playground/issues/10222)
- 🐛☁️ ccloud/replicator and ccloud/mirrormaker2: KRaft source clusters, back in CI with CP 8 [#10218](https://github.com/vdesabou/kafka-docker-playground/issues/10218)
- 🐛🧹 Fix and add to CI 39 untested examples (ksqlDB, REST Proxy, Schema Registry, LDAP, RBAC) [#10206](https://github.com/vdesabou/kafka-docker-playground/issues/10206)
- 🐛📃 write-logs-to-topic: no logs sent to the topic with CP 8 (log4j2) nor CP 7 [#10192](https://github.com/vdesabou/kafka-docker-playground/issues/10192)
- 🐛⛅ other/cli: topic-produce-and-consume.sh consumes the topics of other CI jobs on Confluent Cloud, deleted meanwhile [#10162](https://github.com/vdesabou/kafka-docker-playground/issues/10162)
- 🐛🧪 deep-dive lab container-logs.sh: root cause rows check fails since the rows have an id [#10161](https://github.com/vdesabou/kafka-docker-playground/issues/10161)
- 🐛🔰 schema test-rules: every record fails with java.net.BindException since Schema Registry opens remote JMX on port 10001 [#10160](https://github.com/vdesabou/kafka-docker-playground/issues/10160)
- 🐛🔍 analyze logs: JSON exports of log events (CloudWatch Logs Insights, OpenSearch) are not analyzed [#10127](https://github.com/vdesabou/kafka-docker-playground/issues/10127)
- 🐛⏱️ connect-gcp-bigquery-sink: poll BigQuery instead of a fixed sleep 125 [#10117](https://github.com/vdesabou/kafka-docker-playground/issues/10117)
- 🐛☸️ cfk: the k3d node runs out of ephemeral storage and every following example of the job fails [#10116](https://github.com/vdesabou/kafka-docker-playground/issues/10116)
- 🐛📜 analyze logs: no Occurrences over time chart and wrong period on journalctl logs [#10107](https://github.com/vdesabou/kafka-docker-playground/issues/10107)
- 🐛⛅ run: a successful ccloud example exits 1 when no topic is left on the cluster [#10103](https://github.com/vdesabou/kafka-docker-playground/issues/10103)
- 🐛🛢️ db sql: retry over TCP when MySQL refuses the socket (ERROR 2002) on cfk [#10092](https://github.com/vdesabou/kafka-docker-playground/issues/10092)
- 🐛🛢️ Debezium PostgreSQL incremental snapshot and fully managed XStream examples fail since db sql stops at the first error (duplicate CREATE FUNCTION, stray END; after orclcdc\_readiness.sql) [#10089](https://github.com/vdesabou/kafka-docker-playground/issues/10089)
- 🐛💱 topic produce --transactional-id fails on cfk: could not copy the transactional copier to connect-0 [#10037](https://github.com/vdesabou/kafka-docker-playground/issues/10037)
- 🐛📥 playground topic consume --tail never shows the newest record (multi-line record parser waits for the next one) [#10021](https://github.com/vdesabou/kafka-docker-playground/issues/10021)
- 🐛📥 lambda, datadog, servicenow, azure-functions and salesforce-bulkapi sinks fail: --timeout refused with --min-expected-messages 0 [#10019](https://github.com/vdesabou/kafka-docker-playground/issues/10019)
- 🐛⏱️ cfk CI jobs hang until the 6 hours limit: the --verbose file descriptor of before.sh keeps the run-tests.sh pipe open [#10017](https://github.com/vdesabou/kafka-docker-playground/issues/10017)
- 🐛🗳 playground topic: wrong exit codes, consume/produce/count bugs, cfk topic admin [#9984](https://github.com/vdesabou/kafka-docker-playground/issues/9984)
- 🐛🔐 connector-plugin sourcecode --log: fall back to curl when gh api is refused [#9980](https://github.com/vdesabou/kafka-docker-playground/issues/9980)
- 🐛🧲 tcp-proxy deep-dive lab fails on Linux: open-ui prints Cannot open browser since open\_url [#9978](https://github.com/vdesabou/kafka-docker-playground/issues/9978)
- 🐛🧮 playground run shows ksqlDB / Flink next steps after a fully managed example [#9974](https://github.com/vdesabou/kafka-docker-playground/issues/9974)
- 🐛📦 Maven builds of a few examples still use \~/.m2/settings.xml (401 with an expired private mirror token) [#9968](https://github.com/vdesabou/kafka-docker-playground/issues/9968)
- 🐛🔥 analyze logs: report header shows the last file link as escaped HTML [#9962](https://github.com/vdesabou/kafka-docker-playground/issues/9962)
- 🐛🪄 kdp Alfred workflow: title in italics and setlocale warning in the output window [#9954](https://github.com/vdesabou/kafka-docker-playground/issues/9954)
- 🐛🍔 run menu: esc in pickers ends the run, jar removes zip [#9946](https://github.com/vdesabou/kafka-docker-playground/issues/9946)
- 🐛🪄 kdp Alfred workflow check leaves an untracked scripts/alfred-workflow/\_\_pycache\_\_ [#9940](https://github.com/vdesabou/kafka-docker-playground/issues/9940)
- 🐛📜 playground-run-history loses lines with parallel runs [#9928](https://github.com/vdesabou/kafka-docker-playground/issues/9928)
- 🐛🔐 run --environment ignores PLAYGROUND\_ENVIRONMENT, ccloud flags accepted silently [#9926](https://github.com/vdesabou/kafka-docker-playground/issues/9926)
- 🐛🤖 get-ci-result shows the cfk job for plaintext and nothing when no badge [#9922](https://github.com/vdesabou/kafka-docker-playground/issues/9922)
- 🐛🐳 remove/refresh-cp-docker-images match the wrong versions [#9920](https://github.com/vdesabou/kafka-docker-playground/issues/9920)
- 🐛⬆️ update-version: Go back, tag ↔ zip switch, ccloud [#9918](https://github.com/vdesabou/kafka-docker-playground/issues/9918)
- 🐛📂 commands accept an empty or missing example file [#9916](https://github.com/vdesabou/kafka-docker-playground/issues/9916)
- 🐛🧹 cleanup-cloud-resources deletes resources of other users [#9914](https://github.com/vdesabou/kafka-docker-playground/issues/9914)
- 🐛⛅ run: CI ccloud cleanup skips connectors and topics (IFS leak) [#9912](https://github.com/vdesabou/kafka-docker-playground/issues/9912)
- 🐛🔐 run, re-run and history show ccloud credentials in clear [#9910](https://github.com/vdesabou/kafka-docker-playground/issues/9910)
- 🐛🌍 mdc-kerberos: topic produce / consume require a Schema Registry that can't start, replicator Kerberos examples fail [#9908](https://github.com/vdesabou/kafka-docker-playground/issues/9908)
- 🐛🧲 tcp-proxy get-connections and other REST API calls exit with the curl code and no error under set -e [#9906](https://github.com/vdesabou/kafka-docker-playground/issues/9906)
- 🐛🧮 ksqlDB examples: fix the failures hidden before playground ksqldb sql, and ksqldb wait on queries that never commit [#9902](https://github.com/vdesabou/kafka-docker-playground/issues/9902)
- 🐛🏃 playground run: ENABLE\_\* from the shell missing from flags, history and re-run; doc link warning on non-connector examples [#9898](https://github.com/vdesabou/kafka-docker-playground/issues/9898)

## October 2026
##### 🌟 Enhancements

- 👾🔗 Add Schema Linking example, data contracts with the schema CLI, and --help examples for the schema commands [#9892](https://github.com/vdesabou/kafka-docker-playground/issues/9892)
- 🧠🔰 schema: validate a schema on Schema Registries of several CP versions (throwaway registries) [#9890](https://github.com/vdesabou/kafka-docker-playground/issues/9890)
- 🧠🔗 schema: Schema Linking exporters, --context, contexts and compare between registries [#9888](https://github.com/vdesabou/kafka-docker-playground/issues/9888)
- 🧠🔰 schema: data contract rules (register --rule / --rule-set, test-rules) and derive-schema --name, -o, --register, logical type hints [#9886](https://github.com/vdesabou/kafka-docker-playground/issues/9886)
- 🧠🔰 schema: export and import (keep the schema ids, load a customer's /schemas or \_schemas dump) [#9884](https://github.com/vdesabou/kafka-docker-playground/issues/9884)
- 🧠🔰 schema: describe, history (timeline from \_schemas) and Schema Registry known causes in the log digests [#9881](https://github.com/vdesabou/kafka-docker-playground/issues/9881)
- 🧠🔰 schema: check-compatibility (dry-run registration) and diff (field-level, verdict per rule) [#9876](https://github.com/vdesabou/kafka-docker-playground/issues/9876)
- 🧠🔰 schema: list, --json, --global compatibility and mode, delete fixes and --dry-run, get --schema-only [#9874](https://github.com/vdesabou/kafka-docker-playground/issues/9874)
- 🧠📚 docs: add missing deep dive sections and pages (Flink, TCP proxy, JVM debugging, EC2) [#9871](https://github.com/vdesabou/kafka-docker-playground/issues/9871)
- 🧠☕ connector-plugin search-jar --with-worker: flag plugin classes that the worker config puts in the task clients [#9869](https://github.com/vdesabou/kafka-docker-playground/issues/9869)
- 🧹🔌 connector-plugin: accept a connector class or a fully managed type everywhere, config-key --json [#9863](https://github.com/vdesabou/kafka-docker-playground/issues/9863)
- 🧠☁️ connector-plugin fm-versions: connector version of each cc-connect image, first image with a fix, commits between them [#9861](https://github.com/vdesabou/kafka-docker-playground/issues/9861)
- 🧠🛡️ connector-plugin cve-scan: known vulnerabilities of a plugin version, fixed or not by another one [#9859](https://github.com/vdesabou/kafka-docker-playground/issues/9859)
- 🧠🔧 connector-plugin config-diff: config keys added, removed or changed between two versions, and config-key --since-version [#9857](https://github.com/vdesabou/kafka-docker-playground/issues/9857)
- 🧠🧑‍💻 connector-plugin sourcecode: --log, --files and --grep between versions, --json [#9855](https://github.com/vdesabou/kafka-docker-playground/issues/9855)
- 🧠📚 connector-plugin dependencies: bundled libraries of a plugin version, diff between two versions, first version shipping a library [#9853](https://github.com/vdesabou/kafka-docker-playground/issues/9853)
- 🧠🪪 connector-plugin info: one page on a plugin (license, versions behind, examples and CI, fully managed) [#9851](https://github.com/vdesabou/kafka-docker-playground/issues/9851)
- 🧠☕ connector-plugin search-jar: cached jars, exact class match, --connector-zip, --with-worker and --json [#9849](https://github.com/vdesabou/kafka-docker-playground/issues/9849)
- 🧠🆕 connector-plugin display-last-updated: one Hub request instead of one per plugin, --with-changelog and --json [#9847](https://github.com/vdesabou/kafka-docker-playground/issues/9847)
- 🧠🔢 connector-plugin versions: one-day cache, --from, --latest and --json [#9844](https://github.com/vdesabou/kafka-docker-playground/issues/9844)
- 🧹📚 docs: split the Reproduction toolkit page into one page per topic [#9836](https://github.com/vdesabou/kafka-docker-playground/issues/9836)
- 🧠🏰 history: result, date and preview of each run, --list / --json / --last / --run / --stats / --prune, tab completion [#9833](https://github.com/vdesabou/kafka-docker-playground/issues/9833)
- 🧠🌍 topic compare: is everything replicated between two clusters (or two topics)? [#9828](https://github.com/vdesabou/kafka-docker-playground/issues/9828)
- 🧹🌍 multi-data-center examples: use the playground CLI with --cluster [#9826](https://github.com/vdesabou/kafka-docker-playground/issues/9826)
- 🧠🌍 mdc environments: --cluster for the broker and quota commands [#9824](https://github.com/vdesabou/kafka-docker-playground/issues/9824)
- 🧠🌍 mdc environments: --cluster us|europe for the topic, consumer-group, connector and schema commands [#9822](https://github.com/vdesabou/kafka-docker-playground/issues/9822)
- 🧠🧪 repro: ask before bootstrap stops the running environment, repro import --run and from a URL [#9815](https://github.com/vdesabou/kafka-docker-playground/issues/9815)
- 🧠☸️ analyze logs: --problem to match a CFK support bundle against the issue, and a 📥 data to request section [#9814](https://github.com/vdesabou/kafka-docker-playground/issues/9814)
- 🧠🧪 repro diff: what a reproduction model changes compared with its base example [#9812](https://github.com/vdesabou/kafka-docker-playground/issues/9812)
- 🧠🧪 repro export: a hand-off report (`<model>`.REPRO.md) in every bundle, and --report-only for a Jira [#9810](https://github.com/vdesabou/kafka-docker-playground/issues/9810)
- 🧠🧪 repro list: find reproduction models by case, status, verdict, base example, author or date [#9807](https://github.com/vdesabou/kafka-docker-playground/issues/9807)
- 🧠🧪 repro bisect: run a reproduction model on several versions to find the one that introduced or fixed the problem [#9804](https://github.com/vdesabou/kafka-docker-playground/issues/9804)
- 🧠🧪 repro bootstrap: start from the connector config the customer sent in the interactive menu [#9794](https://github.com/vdesabou/kafka-docker-playground/issues/9794)
- 🧠🧪 repro assert: end a reproduction model with its verdict (reproduced / not reproduced) [#9788](https://github.com/vdesabou/kafka-docker-playground/issues/9788)
- 🧠🧪 repro bootstrap --config: build the model from the connector config the customer sent [#9787](https://github.com/vdesabou/kafka-docker-playground/issues/9787)
- 🧠☸️ analyze logs: match CFK support bundles against the known CFK issues and reduce noise on healthy bundles [#9783](https://github.com/vdesabou/kafka-docker-playground/issues/9783)
- 🧠🧪 repro: expected / actual / jira / status fields in the model header, and playground repro status [#9781](https://github.com/vdesabou/kafka-docker-playground/issues/9781)
- 🧠🔄 connector: read the config formats customers send (CFK, Strimzi, terraform, .properties, REST dumps) and add connector convert [#9779](https://github.com/vdesabou/kafka-docker-playground/issues/9779)
- 🧠🕰️ connector: add connector history [#9774](https://github.com/vdesabou/kafka-docker-playground/issues/9774)
- 🧠📈 connector: add connector metrics [#9773](https://github.com/vdesabou/kafka-docker-playground/issues/9773)
- 🧠🧵 connector: add restart --only-failed, connector tasks and connector topics [#9772](https://github.com/vdesabou/kafka-docker-playground/issues/9772)
- 🧠📚 deep dive: brokers and transactions (playground broker), with a 3-broker lab [#9770](https://github.com/vdesabou/kafka-docker-playground/issues/9770)
- 🧠🖥️ --enable-multiple-brokers: replication factor 3 for the internal topics [#9768](https://github.com/vdesabou/kafka-docker-playground/issues/9768)
- 🧠💱 topic produce: --transactional-id to commit, abort or leave open a transaction [#9766](https://github.com/vdesabou/kafka-docker-playground/issues/9766)
- 🧠🖥️ playground broker: health, stop/start, rolling-restart, transactions, describe, metrics [#9765](https://github.com/vdesabou/kafka-docker-playground/issues/9765)
- 🧠⚙️ playground broker config get|set|delete: dynamic broker configs without restart [#9761](https://github.com/vdesabou/kafka-docker-playground/issues/9761)
- 🧠💰 playground ccloud-costs: HTML report of the range of dates [#9759](https://github.com/vdesabou/kafka-docker-playground/issues/9759)
- 🧠🔀 playground topic reassign|elect-leader: move replicas and leaders between brokers [#9754](https://github.com/vdesabou/kafka-docker-playground/issues/9754)
- 🧠🚦 playground quota get|set|delete: client quotas of users, client ids and connectors [#9751](https://github.com/vdesabou/kafka-docker-playground/issues/9751)
- 🧠🐿️ playground flink sql|list-jobs|cancel, Flink SQL Kafka example, remove old flink/ setups [#9749](https://github.com/vdesabou/kafka-docker-playground/issues/9749)
- 🧠🔍 analyze logs: summary, --connector, --show-config with config changes between restarts, --json-sections [#9747](https://github.com/vdesabou/kafka-docker-playground/issues/9747)
- 🧠🔍 analyze logs: detect and analyze CFK support bundles, shared known causes, sanitization and faster digests [#9745](https://github.com/vdesabou/kafka-docker-playground/issues/9745)
- 🧠🔐 playground salesforce setup: generate a keystore per user instead of the shared S3 one [#9741](https://github.com/vdesabou/kafka-docker-playground/issues/9741)
- 🧠☁️ playground salesforce setup|check: automate the Salesforce org setup [#9739](https://github.com/vdesabou/kafka-docker-playground/issues/9739)
- 🧠🩺 playground config open-diagnose-report-on-failure: open the diagnose HTML report when a connector fails [#9735](https://github.com/vdesabou/kafka-docker-playground/issues/9735)
- 🧠📚 docs: deep dive on replication (Replicator, MirrorMaker 2, Cluster Linking) [#9731](https://github.com/vdesabou/kafka-docker-playground/issues/9731)
- 🧠📚 docs: deep dive on Oracle CDC and XStream [#9730](https://github.com/vdesabou/kafka-docker-playground/issues/9730)
- 🧠📚 docs: deep dive on Confluent for Kubernetes (cfk) [#9729](https://github.com/vdesabou/kafka-docker-playground/issues/9729)
- 🧠🩺 connector create-or-update / wait: run playground connector diagnose automatically when a connector fails [#9727](https://github.com/vdesabou/kafka-docker-playground/issues/9727)
- 🧠🎬 Bite size session: a fully managed connector with a service account loses an ACL [#9725](https://github.com/vdesabou/kafka-docker-playground/issues/9725)
- 🧹🎨 HTML reports: same header and dark theme everywhere (CFK, benchmark, flight recorder, SMT test) [#9723](https://github.com/vdesabou/kafka-docker-playground/issues/9723)
- 🧠💰 AWS cost report: Amazon S3 details (cost and volume per kind of usage, destinations, buckets, hints) [#9719](https://github.com/vdesabou/kafka-docker-playground/issues/9719)
- 🧠📜 cp-changelog: release notes of Confluent Platform versions from the docs changelog feeds [#9715](https://github.com/vdesabou/kafka-docker-playground/issues/9715)
- 🧠📜 connector versions (end of playground run) shows the release notes of the last versions [#9712](https://github.com/vdesabou/kafka-docker-playground/issues/9712)
- 🧠📜 connector-plugin versions --with-changelog and release notes in the --connector-tag picker [#9709](https://github.com/vdesabou/kafka-docker-playground/issues/9709)
- 🧠📜 connector-plugin changelog: release notes of a plugin between two versions [#9694](https://github.com/vdesabou/kafka-docker-playground/issues/9694)
- 🧠💰 HTML report for ccloud / aws / azure costs-history [#9684](https://github.com/vdesabou/kafka-docker-playground/issues/9684)
- 🧠📄 playground run saves a masked copy of its output to a shareable log file [#9663](https://github.com/vdesabou/kafka-docker-playground/issues/9663)
- 👾⬆️ Upgrade playground to default CP 8.4.0 [#9661](https://github.com/vdesabou/kafka-docker-playground/issues/9661)
- 🧠✂️ jscissors rewrite: attach without restart, call trees, HTML report, and JDK 25 method tracing in the flight recorder [#9653](https://github.com/vdesabou/kafka-docker-playground/issues/9653)
- 🧠📊 HTML reports for dlq inspect, heap-dump, connector diff, get-ci-result and container logs [#9650](https://github.com/vdesabou/kafka-docker-playground/issues/9650)
- 🧠📊 analyze logs and connector diagnose: HTML report [#9648](https://github.com/vdesabou/kafka-docker-playground/issues/9648)
- 🧠🦈 tcp-dump: capture from netshoot (no install), and analyze tcp-dump with an HTML report [#9644](https://github.com/vdesabou/kafka-docker-playground/issues/9644)
- 🧠🚇 Tunnels: bore server as a drop-in replacement for ngrok (no monthly quota) [#9604](https://github.com/vdesabou/kafka-docker-playground/issues/9604)
- 🧠🔑 ServiceNow examples: set Identity Type of admin to Machine automatically [#9524](https://github.com/vdesabou/kafka-docker-playground/issues/9524)
- 👾🗃️ ServiceNow sink examples: create u\_test\_table automatically [#9522](https://github.com/vdesabou/kafka-docker-playground/issues/9522)
- 🧠 Add a Deep dives section to the website, starting with block-traffic / degrade-traffic [#9509](https://github.com/vdesabou/kafka-docker-playground/pull/9509)
- 🧠📚 Add a Deep dives section to the website, starting with block-traffic / degrade-traffic [#9508](https://github.com/vdesabou/kafka-docker-playground/issues/9508)
- 🧠⏱️ playground connector create-or-update: wait for the connector by default (strict for examples, warn-only for repro models, --no-wait) [#9502](https://github.com/vdesabou/kafka-docker-playground/issues/9502)
- 🧠📊 playground connector benchmark: end-to-end latency of source connectors in the report, remove topic consume --plot-latencies-timestamp-field [#9487](https://github.com/vdesabou/kafka-docker-playground/issues/9487)
- 🧠🔐 playground repro check: scan repro models for secrets and customer data before they are committed (pre-commit hook) [#9481](https://github.com/vdesabou/kafka-docker-playground/issues/9481)
- 🧠📥 playground topic consume: add --last, --from-timestamp, --partition/--offset, --json, --count, --no-decode, --print-schema [#9479](https://github.com/vdesabou/kafka-docker-playground/issues/9479)
- 🐛📤 playground topic produce: fix keys, headers, batches, --validate and playground stop, add --throughput and --value-format [#9474](https://github.com/vdesabou/kafka-docker-playground/issues/9474)
- 🧠🐌 Add playground debug degrade-traffic (latency, packet loss, corruption) and fix add\_latency functions [#9453](https://github.com/vdesabou/kafka-docker-playground/issues/9453)
- 🧠📦 Make repro export / import self-contained and safe [#9447](https://github.com/vdesabou/kafka-docker-playground/issues/9447)
- ⭐🎬 Bite size sessions: narrated terminal videos that end on the HTML report [#9437](https://github.com/vdesabou/kafka-docker-playground/issues/9437)
- 🧠💀 playground topic dlq inspect and replay [#9433](https://github.com/vdesabou/kafka-docker-playground/issues/9433)
- 🧠✅ playground connector validate and connector diff [#9432](https://github.com/vdesabou/kafka-docker-playground/issues/9432)
- 🧠👥 playground consumer-group reset-offsets and delete [#9431](https://github.com/vdesabou/kafka-docker-playground/issues/9431)
- 🧠☁️ Run fully managed connector examples with a service account [#9425](https://github.com/vdesabou/kafka-docker-playground/issues/9425)
- 🧠📊 playground run --benchmark: benchmark the connector once the example succeeded (also in the run menu) [#9405](https://github.com/vdesabou/kafka-docker-playground/issues/9405)
- 🧠📊 playground connector benchmark: fully managed connectors [#9401](https://github.com/vdesabou/kafka-docker-playground/issues/9401)
- 🧠📊 playground connector benchmark: load for 11 more source examples (spool dir, FilePulse, FileStream, FTPS, HDFS 2, TimescaleDB, CockroachDB, SingleStore, Debezium MongoDB, Lenses ActiveMQ, CloudWatch Logs) [#9399](https://github.com/vdesabou/kafka-docker-playground/issues/9399)
- 🧠📊 playground connector benchmark: load for the SQS, Kinesis, Pub/Sub, SFTP and HDFS 3 source examples [#9395](https://github.com/vdesabou/kafka-docker-playground/issues/9395)
- 🧠📊 playground connector benchmark: annotate the measure on the Grafana dashboards and link to them, Prometheus scrapes every 15s [#9376](https://github.com/vdesabou/kafka-docker-playground/issues/9376)
- 🧠📊 --enable-sql-datagen uses the benchmark-load.bash of the example (no more Java datagen), playground connector benchmark --sessions, MySQL examples on CUSTOMERS [#9374](https://github.com/vdesabou/kafka-docker-playground/issues/9374)
- 🧠📊 playground connector benchmark: record the workers with Java Flight Recorder and show where the time goes, new playground analyze flight-recorder [#9366](https://github.com/vdesabou/kafka-docker-playground/issues/9366)
- 🧠🔀 connect-testing-smt-filestream-sink: show all the ways to use playground connector smt test, plus --no-open and --smt-jar with dependencies [#9360](https://github.com/vdesabou/kafka-docker-playground/issues/9360)
- ⭐🔀 playground connector smt test: run a transform chain on a record, step by step, with an HTML report [#9358](https://github.com/vdesabou/kafka-docker-playground/issues/9358)
- ⭐📊 Add playground connector benchmark [#9347](https://github.com/vdesabou/kafka-docker-playground/issues/9347)
- 🧠🏃 Add a CLI preferences submenu to the playground run menu [#9341](https://github.com/vdesabou/kafka-docker-playground/issues/9341)
- 🧠⏱️ Add playground connector wait, topic wait-for-records and create-or-update --wait [#9339](https://github.com/vdesabou/kafka-docker-playground/issues/9339)
- 🧠📏 Add playground topic get-size command (and topic list --sort-by-size) [#9327](https://github.com/vdesabou/kafka-docker-playground/issues/9327)
- 🧠🤖 Document the Claude Code setup and skills [#9294](https://github.com/vdesabou/kafka-docker-playground/issues/9294)
- 🧠🔬 Move the analysis commands to playground analyze and add --sample to all of them [#9292](https://github.com/vdesabou/kafka-docker-playground/issues/9292)
- 🧠🔮 Add playground debug oracle-xstream-analyze to analyze Oracle XStream diagnostics reports [#9290](https://github.com/vdesabou/kafka-docker-playground/issues/9290)
- 🧹📚 Rewrite connect/ and ccloud/ example READMEs to a common template [#9286](https://github.com/vdesabou/kafka-docker-playground/issues/9286)
- 🧠🧵 Add playground debug thread-analyze, and take thread dumps with kill -3 (no JDK install, no restart) [#9279](https://github.com/vdesabou/kafka-docker-playground/issues/9279)
- 🧠🗑️ Enable GC logs by default in the playground environments [#9277](https://github.com/vdesabou/kafka-docker-playground/issues/9277)
- 🧠🗑️ playground debug gc-analyze: fix JDK 8 / CMS / GenZGC parsing, rotation and restarts, correct figures, Kafka-aware recommendations [#9275](https://github.com/vdesabou/kafka-docker-playground/issues/9275)
- 🧠💾 playground debug heap-analyze: run Eclipse MAT headless (leak suspects, retained sizes, --compare), fail loudly [#9273](https://github.com/vdesabou/kafka-docker-playground/issues/9273)
- 🧠☸️ playground debug cfk cfk-bundle-analyze: work offline, fix detection, sanitizer and tar extraction [#9271](https://github.com/vdesabou/kafka-docker-playground/issues/9271)
- ⭐👾 Add IBM MQ Source (IBM's own version) connector example [#9269](https://github.com/vdesabou/kafka-docker-playground/issues/9269)
- ⭐👾 Add IBM MQ Sink (IBM's own version) connector example [#9267](https://github.com/vdesabou/kafka-docker-playground/issues/9267)
- ⭐☸️ Add cfk-rbac environment: Confluent for Kubernetes with RBAC [#9261](https://github.com/vdesabou/kafka-docker-playground/issues/9261)
- 🧠🔐 Add playground rbac role-binding and acl commands for the rbac-sasl-plain environment [#9242](https://github.com/vdesabou/kafka-docker-playground/issues/9242)
- 🧠🏃 playground run: --schema-registry-tag, --ksqldb-tag and --control-center-tag [#9235](https://github.com/vdesabou/kafka-docker-playground/issues/9235)
- 🧠🏃 playground run menu: only offer the environments the example supports [#9231](https://github.com/vdesabou/kafka-docker-playground/issues/9231)
- 🧠🏃 playground run: warn about known-bad option combinations before anything starts [#9227](https://github.com/vdesabou/kafka-docker-playground/issues/9227)
- 🧠🏃 playground run menu: one toggle per option, and current values next to entries [#9225](https://github.com/vdesabou/kafka-docker-playground/issues/9225)
- 🧠🏃 playground run: connect log level option, switch to a sibling example and create a repro model from the menu [#9217](https://github.com/vdesabou/kafka-docker-playground/issues/9217)
- 👾🔷 Add Azure Data Explorer (Kusto) Sink connector example [#9214](https://github.com/vdesabou/kafka-docker-playground/issues/9214)
- 🧠🏃 Add community images, KRaft and legacy Control Center options to playground run [#9213](https://github.com/vdesabou/kafka-docker-playground/issues/9213)
- 🧹🐧 Use Ubuntu 26.04 for docker CI runs and playground ec2 [#9209](https://github.com/vdesabou/kafka-docker-playground/issues/9209)
- 🧠🪵 container display-error-all: only report records with an explicit level, hide containers without findings [#9205](https://github.com/vdesabou/kafka-docker-playground/issues/9205)
- 🧹🤖 Add kdp-new-example and kdp-pr-review skills, shared read-only allow-list, fix playground-cli skill docs [#9195](https://github.com/vdesabou/kafka-docker-playground/issues/9195)
- 🧠🔥 playground run: show the CI failure when an example that is red in CI fails locally [#9193](https://github.com/vdesabou/kafka-docker-playground/issues/9193)
- 🧠🩺 playground connector status: suggest playground connector diagnose when a connector fails [#9191](https://github.com/vdesabou/kafka-docker-playground/issues/9191)
- 🧠🩺 Add playground connector diagnose to check status, errors and progress in one call [#9189](https://github.com/vdesabou/kafka-docker-playground/issues/9189)
- 🧠📖 Add --checkout-only to playground connector-plugin sourcecode [#9185](https://github.com/vdesabou/kafka-docker-playground/issues/9185)
- 🧠🔍 Add --json output to playground find-example [#9183](https://github.com/vdesabou/kafka-docker-playground/issues/9183)
- 🧠📖 Add playground connector-plugin config-key to explain a connector configuration key [#9181](https://github.com/vdesabou/kafka-docker-playground/issues/9181)
- 🧠🤖 Add playground debug analyze-logs and repro bootstrap --no-run for agents [#9179](https://github.com/vdesabou/kafka-docker-playground/issues/9179)
- 🧠🦭 Add playground switch-podman and switch-docker commands [#8977](https://github.com/vdesabou/kafka-docker-playground/issues/8977)
- 🧠⚡ Confluent Cloud stack creation (environment, cluster, keys) wastes \~95s on fixed sleeps and redundant calls [#8962](https://github.com/vdesabou/kafka-docker-playground/issues/8962)
- 🧹☁️ Delete Confluent Cloud connectors and topics of the last run on playground stop and before the next run [#8942](https://github.com/vdesabou/kafka-docker-playground/issues/8942)
- 🧹☁️ Show Confluent Cloud leftovers (connectors, topics) at the end of a run and in playground status [#8941](https://github.com/vdesabou/kafka-docker-playground/issues/8941)
- 🧹☁️ cleanup-cloud-resources: also delete topics created by fully managed source connectors on a shared cluster [#8940](https://github.com/vdesabou/kafka-docker-playground/issues/8940)
- 🧹☁️ Improve cleanup-cloud-resources to delete topics only created by user [#8939](https://github.com/vdesabou/kafka-docker-playground/issues/8939)
- 🧹☁️ Delete dlq, error and success topics when a fully managed connector is deleted [#8938](https://github.com/vdesabou/kafka-docker-playground/issues/8938)
- ⭐🦭 Podman support for playground [#8933](https://github.com/vdesabou/kafka-docker-playground/issues/8933)
- ⭐👾 Add ChromaDB Sink Fully Managed Connector example [#8914](https://github.com/vdesabou/kafka-docker-playground/issues/8914)
- ⭐👾 Add Google BigQuery Source (JDBC) Fully Managed Connector example [#8913](https://github.com/vdesabou/kafka-docker-playground/issues/8913)
- ⭐👾 Add Microsoft Dynamics 365 CRM Source Fully Managed Connector example [#8912](https://github.com/vdesabou/kafka-docker-playground/issues/8912)
- ⭐👾 Add Marketo Sink Connector Fully Managed Connector example [#8911](https://github.com/vdesabou/kafka-docker-playground/issues/8911)
- ⭐👾 Add DataStax Sink Connector Fully Managed Connector example [#8910](https://github.com/vdesabou/kafka-docker-playground/issues/8910)
- ⭐👾 Add Azure Data Explorer (Kusto) Database Sink Fully Managed Connector example [#8909](https://github.com/vdesabou/kafka-docker-playground/issues/8909)
- 🧹☕ Add retries when java components are built to avoid Maven Central rate-limiting (HTTP 429) [#8908](https://github.com/vdesabou/kafka-docker-playground/issues/8908)
- 🧠⬆️ Upgrade to Bashly to 2.0.0 [#8907](https://github.com/vdesabou/kafka-docker-playground/issues/8907)
- ⭐📡 Add Confluent Telemetry Reporter (proactive support) by default [#8906](https://github.com/vdesabou/kafka-docker-playground/issues/8906)

##### 🐛 Bugs

- 🐛🐞 debug java-debug / remote debugging / testssl and ec2 instance name bugs [#9873](https://github.com/vdesabou/kafka-docker-playground/issues/9873)
- 🐛📄 run log: wrong connector parameter list, docker compose frames and duplicated lines [#9838](https://github.com/vdesabou/kafka-docker-playground/issues/9838)
- 🐛🏰 history: unquoted run lines, dead entries, esc still prompts, secrets in clear [#9832](https://github.com/vdesabou/kafka-docker-playground/issues/9832)
- 🐛🌍 mdc environments fail at startup: wait\_container\_ready needs a cluster since #9823 [#9830](https://github.com/vdesabou/kafka-docker-playground/issues/9830)
- 🐛🌍 mdc environments start their containers twice, kerberos recreate uses the wrong compose order [#9819](https://github.com/vdesabou/kafka-docker-playground/issues/9819)
- 🐛🔍 analyze logs: the exception chains of killed tasks are missing since the shared known causes [#9757](https://github.com/vdesabou/kafka-docker-playground/issues/9757)
- 🐛☸️ cfk: connector offsets get|alter|reset and the auto-diagnose fail with 'could not find current CP version from docker ps' [#9743](https://github.com/vdesabou/kafka-docker-playground/issues/9743)
- 🐛🐘 hdfs2-sink-ha-kerberos still fails on podman: namenode format is not retried when the journal nodes reject it [#9716](https://github.com/vdesabou/kafka-docker-playground/issues/9716)
- 🐛💸 Oracle pdb examples delete and re-download the 11 GB Oracle image in CI [#9692](https://github.com/vdesabou/kafka-docker-playground/issues/9692)
- 🐛🐳 playground container set-environment-variables writes an invalid compose override (remote debugging broken) [#9515](https://github.com/vdesabou/kafka-docker-playground/issues/9515)
- 🐛📥 playground topic consume garbles and doesn't count records with multi-line headers (dead letter queues) [#9514](https://github.com/vdesabou/kafka-docker-playground/issues/9514)
- 🐛🛑 playground stop fails when --connector-tag is set, the previous example keeps running [#9504](https://github.com/vdesabou/kafka-docker-playground/issues/9504)
- 🐛🔌 playground connector create-or-update: sed-built request bodies, --initial-state with several workers, hangs without a terminal [#9484](https://github.com/vdesabou/kafka-docker-playground/issues/9484)
- 🐛📥 playground topic consume: --min-expected-messages checks offsets, hangs on transactional topics, slow, | in data breaks the display [#9477](https://github.com/vdesabou/kafka-docker-playground/issues/9477)
- 🐛📤 playground topic produce generates out-of-range int32 values for Protobuf schemas [#9467](https://github.com/vdesabou/kafka-docker-playground/issues/9467)
- 🐛📤 playground topic produce --validate fails on CP 8.x (schema-validator built with JDK 11) [#9466](https://github.com/vdesabou/kafka-docker-playground/issues/9466)
- 🐛📋 get-topic-list hides topics whose name contains delete, checkpoint or connect- [#9461](https://github.com/vdesabou/kafka-docker-playground/issues/9461)
- 🐛☸️ cfk: default CP version hardcoded to 8.3.0 instead of the default tag of utils.sh [#9265](https://github.com/vdesabou/kafka-docker-playground/issues/9265)
- 🐛🔐 rbac-with-anonymous-sr: anonymous requests to Schema Registry get 401 Unauthorized [#9251](https://github.com/vdesabou/kafka-docker-playground/issues/9251)
- 🐛🔐 rbac-sasl-plain: ksqldb-server restarts in a loop (Schema Registry 401 Unauthorized) [#9250](https://github.com/vdesabou/kafka-docker-playground/issues/9250)
- 🐛🏃 playground run menu: leftover characters ("er") on some terminals because of ZWJ emojis [#9238](https://github.com/vdesabou/kafka-docker-playground/issues/9238)
- 🐛🏃 playground run --enable-multiple-connect-workers modifies the example's docker-compose file [#9229](https://github.com/vdesabou/kafka-docker-playground/issues/9229)
- 🐛🧪 playground repro bootstrap: Go back creates the first model, empty description from the run menu [#9223](https://github.com/vdesabou/kafka-docker-playground/issues/9223)
- 🐛🏃 playground run: quitting the menu opens the last example or leaves run.test\_file on it [#9221](https://github.com/vdesabou/kafka-docker-playground/issues/9221)
- 🐛🦟 mqtt examples fail on cfk+podman: Ubuntu 26.04 AppArmor 'mosquitto' profile blocks config files outside /etc/mosquitto [#9207](https://github.com/vdesabou/kafka-docker-playground/issues/9207)
- 🐛🍃 fm-mongodb-sink/source/debezium-mongodb-source crash on CI: mongo:latest pulls MongoDB 8.0 which refuses to start on Linux kernel 6.19+ [#9124](https://github.com/vdesabou/kafka-docker-playground/issues/9124)
- 🐛📥 playground topic consume can hang forever: --timeout never applied, ccloud record count overestimated [#9111](https://github.com/vdesabou/kafka-docker-playground/issues/9111)
- 🐛🐚 zsh users sourcing completions.bash get "bad option: -a" since Bashly 2.0 [#9069](https://github.com/vdesabou/kafka-docker-playground/issues/9069)
- 🐛🔁 Connect REST API calls fail on 409 during a worker rebalance instead of retrying [#9066](https://github.com/vdesabou/kafka-docker-playground/issues/9066)
- 🐛🔢 playground topic get-number-records fails when connect is disabled: Could not find current CP version from docker ps [#9065](https://github.com/vdesabou/kafka-docker-playground/issues/9065)
- 🐛❄️ snowflake examples failing with "JWT token is invalid" [#8932](https://github.com/vdesabou/kafka-docker-playground/issues/8932)
- 🐛💼 clashes between Salesforce tests (audit, sinks excluded) [#8931](https://github.com/vdesabou/kafka-docker-playground/issues/8931)
- 🐛💼 SFDC examples: Unique PushTopic names per script and environment [#8930](https://github.com/vdesabou/kafka-docker-playground/issues/8930)

## September 2026
##### 🌟 Enhancements

- 🧠 Improvements to playground container logs [#8882](https://github.com/vdesabou/kafka-docker-playground/issues/8882)
- 🧠 Add playground find-example command [#8881](https://github.com/vdesabou/kafka-docker-playground/issues/8881)
- 🤖💀 Get rid of MCP playground [#8880](https://github.com/vdesabou/kafka-docker-playground/issues/8880)
- 🧠 Remove playground ai command [#8878](https://github.com/vdesabou/kafka-docker-playground/issues/8878)
- 🧠 Add Stream Catalog tag commands (playground topic tag) [#8877](https://github.com/vdesabou/kafka-docker-playground/issues/8877)
- 🧠  playground connector error-recommendations command [#8876](https://github.com/vdesabou/kafka-docker-playground/issues/8876)
- 🧠 Add playground topic get-offsets command [#8875](https://github.com/vdesabou/kafka-docker-playground/issues/8875)
- 🧠 Add playground consumer-group commands [#8874](https://github.com/vdesabou/kafka-docker-playground/issues/8874)
- 📚 Improve docs for CLI [#8857](https://github.com/vdesabou/kafka-docker-playground/issues/8857)
- 🧠⭐🔐 Add playground secrets commands [#8845](https://github.com/vdesabou/kafka-docker-playground/issues/8845)
- 👾 Upgrade playground to default CP 8.3.2 [#8844](https://github.com/vdesabou/kafka-docker-playground/issues/8844)
- 🧠 Add "edit" and "alter" aliases to playground container/connector update commands [#8825](https://github.com/vdesabou/kafka-docker-playground/issues/8825)
- 🐳 Remove usage of deprecated cp-server-connect-base and cp-kafka-connect-base Docker images [#8817](https://github.com/vdesabou/kafka-docker-playground/issues/8817)

##### 🐛 Bugs

- 🐛 playground topic get-number-records returns 0 when ccloud topic used with transactional producer [#8824](https://github.com/vdesabou/kafka-docker-playground/issues/8824)

## August 2026
##### 🌟 Enhancements

- ⭐👾 Add Fully managed connector custom SMT example [#7946](https://github.com/vdesabou/kafka-docker-playground/issues/7946)

##### 🐛 Bugs

- 🐛 fix function version\_gt to handle tags like 8.1.x-7616-ubi9 [#8755](https://github.com/vdesabou/kafka-docker-playground/issues/8755)

## July 2026
##### 🌟 Enhancements

- 👾 Salesforce is Retiring the OAuth Username‑Password Flow — All examples (except bulk api source and sink) are now using JWT flow [#8666](https://github.com/vdesabou/kafka-docker-playground/issues/8666)
- ⭐👾 Add SMT tests covering all Confluent Platform-supported transforms [#8579](https://github.com/vdesabou/kafka-docker-playground/issues/8579)
- 👾 Add netezza sink example [#8337](https://github.com/vdesabou/kafka-docker-playground/issues/8337)
- 👾 Remove EOL Oracle CDC and JDBC examples with Oracle 11, 12 and 18 [#8210](https://github.com/vdesabou/kafka-docker-playground/issues/8210)
- ⭐👾 Add fully-managed Google Cloud Spanner CDC Source (Debezium) connector example [#8097](https://github.com/vdesabou/kafka-docker-playground/issues/8097)
- ⭐🧠 Add playground `<container/pod>` update command [#8081](https://github.com/vdesabou/kafka-docker-playground/issues/8081)
- 🧠 rename command display-error-all-containers to display-error-all [#7959](https://github.com/vdesabou/kafka-docker-playground/issues/7959)
- 🧠 Update playground ec2 create to use ubuntiu 22.04 instead of 20 [#7951](https://github.com/vdesabou/kafka-docker-playground/issues/7951)
- 🔐 Replace CLOUD\_API\_KEY by CONFLUENT\_CLOUD\_API\_KEY / CLOUD\_API\_SECRET by CONFLUENT\_CLOUD\_API\_SECRET [#7947](https://github.com/vdesabou/kafka-docker-playground/issues/7947)
- ⭐🧠 Add --terraform option to playground connector create-or-update-connector when using fully managed example [#7938](https://github.com/vdesabou/kafka-docker-playground/issues/7938)
- ⭐✨☸️ Run any onprem connector example using Confluent For Kubernetes (CFK) completely transparently using `--environment cfk` CLI option [#7865](https://github.com/vdesabou/kafka-docker-playground/issues/7865)

## June 2026
##### 🌟 Enhancements

- 🧠 Add jdk 25 to playground container change-jdk command [#7863](https://github.com/vdesabou/kafka-docker-playground/issues/7863)
- 👾 Update default version to CP 8.3.0 [#7828](https://github.com/vdesabou/kafka-docker-playground/issues/7828)
- 🧠 Add --grep option to playground container logs [#7827](https://github.com/vdesabou/kafka-docker-playground/issues/7827)
- 🧠 Add playground tools redos-check [#7826](https://github.com/vdesabou/kafka-docker-playground/issues/7826)
- 🧠 add --normalize option to playground schema register [#7825](https://github.com/vdesabou/kafka-docker-playground/issues/7825)
- 🧠 add playground schema set-alias and get-alias commands [#7824](https://github.com/vdesabou/kafka-docker-playground/issues/7824)
- 👾 Add How to process DLQ records example [#7823](https://github.com/vdesabou/kafka-docker-playground/issues/7823)
- ⭐👾 Add self-managed ClickHouse Kafka Connect Sink example [#7822](https://github.com/vdesabou/kafka-docker-playground/issues/7822)
- ⭐👾 Add fully-managed Salesforce Source V2 connector example [#7820](https://github.com/vdesabou/kafka-docker-playground/issues/7820)
- 🧠 Migrate playground ai to claude [#7810](https://github.com/vdesabou/kafka-docker-playground/issues/7810)

##### 🐛 Bugs

- 🐛 playground topic consume –plot-latencies-timestamp-field is broken [#7813](https://github.com/vdesabou/kafka-docker-playground/issues/7813)
- 🐛 license error with self-managed connector with --environment ccloud [#7812](https://github.com/vdesabou/kafka-docker-playground/issues/7812)

## May 2026
##### 🌟 Enhancements

- ⭐👾 Add fully-managed Google Cloud Firestore Sink connector example [#7811](https://github.com/vdesabou/kafka-docker-playground/issues/7811)
- 👾 Update playground to CP 8.2.1 by default [#7794](https://github.com/vdesabou/kafka-docker-playground/issues/7794)
- 🧠 Add CFK support bundle analyzer and playground debug cfk-bundle-analyze command [#7790](https://github.com/vdesabou/kafka-docker-playground/issues/7790)
- ⭐👾 Add Fully Managed IBM Db2 Source (JDBC) Connector example (include SSL example) [#7770](https://github.com/vdesabou/kafka-docker-playground/issues/7770)
- ⭐👾 Add Fully Managed Azure Log Analytics V2 Sink Connector example [#7764](https://github.com/vdesabou/kafka-docker-playground/issues/7764)
- 👾 Make custom aws credentials provider configurable when using AWS v2 sdk [#7760](https://github.com/vdesabou/kafka-docker-playground/issues/7760)
- ⭐👾 Add fully managed Solace Source Connector example [#7759](https://github.com/vdesabou/kafka-docker-playground/issues/7759)
- ⭐👾 Add fully managed MongoDB CDC Source (Debezium) Connector example (include SSL example) [#7757](https://github.com/vdesabou/kafka-docker-playground/issues/7757)

##### 🐛 Bugs

- 🐞 Remove manual installation of JDBC microsoft driver for JDBC examples [#7791](https://github.com/vdesabou/kafka-docker-playground/issues/7791)

## April 2026
##### 🌟 Enhancements

- 👾 Add debezium mongodb example with SSL [#7736](https://github.com/vdesabou/kafka-docker-playground/issues/7736)
- ❄️ Migrate connect/connect-snowflake-sink to V4 [#7727](https://github.com/vdesabou/kafka-docker-playground/issues/7727)
- 🧠 Add --open option to playground connector-plugin sourcecode to open project in editor [#7719](https://github.com/vdesabou/kafka-docker-playground/issues/7719)
- 🧠 Add emojis in --connector-plugin selection [#7707](https://github.com/vdesabou/kafka-docker-playground/issues/7707)
- 🧠 add warning for connect workers not running in playground connector status (only when --enable-multiple-connect-workers is used) [#7706](https://github.com/vdesabou/kafka-docker-playground/issues/7706)
- 🧠 add leader emoji 👑 in playground connector status (only when --enable-multiple-connect-workers is used) [#7705](https://github.com/vdesabou/kafka-docker-playground/issues/7705)
- 🧠 add playground connector display-leader-name [#7704](https://github.com/vdesabou/kafka-docker-playground/issues/7704)
- 👾 Add snowflake sink examples with Iceberg [#7700](https://github.com/vdesabou/kafka-docker-playground/issues/7700)
- 🧠 Add playground debug heap-analyze command [#7699](https://github.com/vdesabou/kafka-docker-playground/issues/7699)
- 🧠 Use mcp-confluent bot cloud and local with playground ai [#7696](https://github.com/vdesabou/kafka-docker-playground/issues/7696)
- 🪦 Remove End-of-Life Fully-Managed examples [#7694](https://github.com/vdesabou/kafka-docker-playground/issues/7694)
- 👾 Add fully managed IBM MQ sink and source examples with mTLS [#7685](https://github.com/vdesabou/kafka-docker-playground/issues/7685)

##### 🐛 Bugs

- 🐛 wrong minimal supported connector version check when --pipeline is used [#7697](https://github.com/vdesabou/kafka-docker-playground/issues/7697)

## March 2026
##### 🌟 Enhancements

- 👾 Add example to easily test sink connectors with SMT [#7675](https://github.com/vdesabou/kafka-docker-playground/issues/7675)
- 👾 Update default CP version to 8.2.0 [#7671](https://github.com/vdesabou/kafka-docker-playground/issues/7671)
- 🧠 playground topic delete: handle regex for --topic flag [#7659](https://github.com/vdesabou/kafka-docker-playground/issues/7659)
- 👾 Add Redact Confluent Logs in Confluent Platform example [#7653](https://github.com/vdesabou/kafka-docker-playground/issues/7653)
- 🧠 Add playground schema validate-new-schemas [#7652](https://github.com/vdesabou/kafka-docker-playground/issues/7652)
- 👾 Add example for KIP-1054: Support external schemas in JSONConverter (starting in CP 8.2.0) [#7602](https://github.com/vdesabou/kafka-docker-playground/issues/7602)
- 🧠⭐ Add playground connector display-metrics-api-with-grafana for fully managed connectors [#7601](https://github.com/vdesabou/kafka-docker-playground/issues/7601)

##### 🐛 Bugs

- 🐛 Fix faker deprecated warnings [#7643](https://github.com/vdesabou/kafka-docker-playground/issues/7643)
- 🐛 CP 8.2.0: fix deprecated properties in topic produce and consume [#7642](https://github.com/vdesabou/kafka-docker-playground/issues/7642)
- 🐛 Fix Loading class com.mysql.jdbc.Driver'. This is deprecated [#7596](https://github.com/vdesabou/kafka-docker-playground/issues/7596)




## February 2026
##### 🌟 Enhancements

- 🧠🤩 Add playground connector display-metrics-api for fully managed connectors [#7597](https://github.com/vdesabou/kafka-docker-playground/issues/7597)
- 👾 Add http sink example with ElasticSearch v9 example [#7595](https://github.com/vdesabou/kafka-docker-playground/issues/7595)
- 👾 Add example of source connector using schema id in kafka header [#7582](https://github.com/vdesabou/kafka-docker-playground/issues/7582)
- 👾 Set default tag to CP 8.1.1 [#7572](https://github.com/vdesabou/kafka-docker-playground/issues/7572)
- 🧠🤩 Add --schema-id-in-header option to playground topic produce [#7570](https://github.com/vdesabou/kafka-docker-playground/issues/7570)
- 👾 Add IBM MQ Source example with bindings mode [#7568](https://github.com/vdesabou/kafka-docker-playground/issues/7568)
- 👾 Add Debezium mongo example with incremental snapshot triggered via signal kafka topic [#7566](https://github.com/vdesabou/kafka-docker-playground/issues/7566)
- 👾 Add Debezium postgres example with incremental snapshot triggered via signal kafka topic [#7565](https://github.com/vdesabou/kafka-docker-playground/issues/7565)
- 👾 Add Oracle Xstream example with blocking snapshot triggered via signal kafka topic [#7564](https://github.com/vdesabou/kafka-docker-playground/issues/7564)
- 👾 Add Debezium sqlserver example with incremental snapshot triggered via signal kafka topic [#7563](https://github.com/vdesabou/kafka-docker-playground/issues/7563)
- 👾⭐ Add fully-managed Elasticsearch Sink V2 example [#7561](https://github.com/vdesabou/kafka-docker-playground/issues/7561)
- ⭐ Use MFA for Azure examples (az login) [#7553](https://github.com/vdesabou/kafka-docker-playground/issues/7553)
- 👾 Add in grafana specific metrics for Oracle Xstream CDC connector [#7535](https://github.com/vdesabou/kafka-docker-playground/issues/7535)

## January 2026
##### 🌟 Enhancements

- 👾 Add FM IBM Source and Sink examples with EOS [#7541](https://github.com/vdesabou/kafka-docker-playground/issues/7541)
- 👾 Add FM IBM MQ sink and source with ssl examples [#7538](https://github.com/vdesabou/kafka-docker-playground/issues/7538)
- 🧠 Add playground connector translate command for Translate Self Managed Connector Plugin Configurations to Fully Managed Connector Plugin Configurations [#7537](https://github.com/vdesabou/kafka-docker-playground/issues/7537)
- 🧠 playground debug log-level: add support for KIP-976 (Cluster-wide dynamic log adjustment for Kafka Connect) [#7536](https://github.com/vdesabou/kafka-docker-playground/issues/7536)
- 👾 Add PostgresSource example with SSL [#7534](https://github.com/vdesabou/kafka-docker-playground/issues/7534)
- 👾 Add PostgresSink example with SSL [#7532](https://github.com/vdesabou/kafka-docker-playground/issues/7532)
- 👾 pull latest ngrok/ngrok automatically [#7510](https://github.com/vdesabou/kafka-docker-playground/issues/7510)
- 🧠 Add option to add connector plugin when using playground repro bootstrap command [#7509](https://github.com/vdesabou/kafka-docker-playground/issues/7509)
- 👾 Add Fully Managed IBM MQ Sink connector example [#7500](https://github.com/vdesabou/kafka-docker-playground/issues/7500)
- 🧠 Add playground run menu option ❌🎰🎯 Unset cluster name [#7499](https://github.com/vdesabou/kafka-docker-playground/issues/7499)
- 🧠🧞‍♂️⭐ Add playground ai command [#7130](https://github.com/vdesabou/kafka-docker-playground/issues/7130)

##### 🐛 Bugs

- 🐛 --cluster-region selection menu is broken as not selecting cloud provider [#7498](https://github.com/vdesabou/kafka-docker-playground/issues/7498)





## December 2025
##### 🌟 Enhancements

- 🧠 Add aws and azure costs history at the end of the tests [#7480](https://github.com/vdesabou/kafka-docker-playground/issues/7480)
- 👾 Add debezium postgres example with TimescaleDB [#7472](https://github.com/vdesabou/kafka-docker-playground/issues/7472)
- 👾 Add S3 sink example IRSA custom credentials provider example with assume role [#7461](https://github.com/vdesabou/kafka-docker-playground/issues/7461)
- 🧠 Add --show-internal to playground topic list [#7460](https://github.com/vdesabou/kafka-docker-playground/issues/7460)
- 👾 Add fully managed Oracle Xstream example with wallet [#7450](https://github.com/vdesabou/kafka-docker-playground/issues/7450)
- 👾 Make AZURE\_REGION in azure examples configurable via environment variable [#7449](https://github.com/vdesabou/kafka-docker-playground/issues/7449)
- 🧠 set remote-debugging by default for connect container [#7446](https://github.com/vdesabou/kafka-docker-playground/issues/7446)
- 👾 Add http source example with simple incrementing [#7400](https://github.com/vdesabou/kafka-docker-playground/issues/7400)
- 👾 Configure Cluster for Confluent Control Center Client Monitoring [#7399](https://github.com/vdesabou/kafka-docker-playground/issues/7399)
- 🧠 playground connector create-or-update: offer to update connector config when getting Invalid JSON [#7398](https://github.com/vdesabou/kafka-docker-playground/issues/7398)
- 👾 Add http source example with chaining offset [#7393](https://github.com/vdesabou/kafka-docker-playground/issues/7393)
- 👾 Add http source example with cursor pagination [#7392](https://github.com/vdesabou/kafka-docker-playground/issues/7392)

##### 🐛 Bugs

- 🐛 OSX mounting error with VirtioFS [#7430](https://github.com/vdesabou/kafka-docker-playground/issues/7430)
- 🐛 invalid argument bug with playground re-run [#7429](https://github.com/vdesabou/kafka-docker-playground/issues/7429)
- 🐛 playground topic consume hang when read\_committed is used [#7428](https://github.com/vdesabou/kafka-docker-playground/issues/7428)



## November 2025
##### 🌟 Enhancements

- 👾 IBM MQ examples working with ARM64 with emulation [#7388](https://github.com/vdesabou/kafka-docker-playground/issues/7388)
- 👾 Add playground topic produce example [#7384](https://github.com/vdesabou/kafka-docker-playground/issues/7384)
- 👾 Add IBM MQ source example with BytesMessage [#7380](https://github.com/vdesabou/kafka-docker-playground/issues/7380)
- 🧠⭐ integrate avro-random-generator to playground topic produce [#7377](https://github.com/vdesabou/kafka-docker-playground/issues/7377)
- 👾⭐ Add fully managed Neo4j Sink Connector example [#7371](https://github.com/vdesabou/kafka-docker-playground/issues/7371)
- 👾⭐ Add fully managed InfluxDB 3 Sink Connector example [#7370](https://github.com/vdesabou/kafka-docker-playground/issues/7370)
- 👾 Add Oracle Xstream blocking snapshot example [#7351](https://github.com/vdesabou/kafka-docker-playground/issues/7351)
- 👾 Oracle Xstream 1.3.0: add example fpr for one-way and two-way TLS (mutual TLS) using Oracle client wallets. [#7332](https://github.com/vdesabou/kafka-docker-playground/issues/7332)
- 🧠 Add disable-remote-debugging commands [#7331](https://github.com/vdesabou/kafka-docker-playground/issues/7331)
- 👾 Add orclcdc\_readiness to xstreams examples [#7328](https://github.com/vdesabou/kafka-docker-playground/issues/7328)

##### 🐛 Bugs

- 🐛 playground topic consume hanging on big records [#7385](https://github.com/vdesabou/kafka-docker-playground/issues/7385)
- Salesforce has now disabled Connected Apps unless you manually enabled them [#7364](https://github.com/vdesabou/kafka-docker-playground/issues/7364)
- 🐛 cp 8.1: jre instead of jdk: jmap and jstack are no longer available [#7356](https://github.com/vdesabou/kafka-docker-playground/issues/7356)
- 🐛 topic produce is slow when --record-size  is set with  and --nb-messages is high [#7346](https://github.com/vdesabou/kafka-docker-playground/issues/7346)
- 🐛 slow topic produce with --forced-value [#7345](https://github.com/vdesabou/kafka-docker-playground/issues/7345)
- 🐛 topic produce  Expected record-start. Got VALUE\_STRING [#7344](https://github.com/vdesabou/kafka-docker-playground/issues/7344)



## October 2025
##### 🌟 Enhancements

- 👾 Keep Control-center next gen image up to date [#7323](https://github.com/vdesabou/kafka-docker-playground/issues/7323)
- 🧠⭐ Add --compile option to playground connector-plugin sourcecode [#7321](https://github.com/vdesabou/kafka-docker-playground/issues/7321)
- 👾 Add acknowledgment support test for splunk-s2s-source connector [#7311](https://github.com/vdesabou/kafka-docker-playground/issues/7311)
- 🧠 Add --sensitive-property to playground connector connector-migration-utility migrate [#7307](https://github.com/vdesabou/kafka-docker-playground/issues/7307)
- 👾 Add onprem HTTP sink v2 (confluent employees only) example [#7306](https://github.com/vdesabou/kafka-docker-playground/issues/7306)
- 👾 Add onprem HTTP source v2 (confluent employees only) example [#7305](https://github.com/vdesabou/kafka-docker-playground/issues/7305)
- 👾 Add Dynamodb Sink example with custom credential provider [#7273](https://github.com/vdesabou/kafka-docker-playground/issues/7273)
- 👾 Update AWS S3 Source to use AWS SDK v2 [#7272](https://github.com/vdesabou/kafka-docker-playground/issues/7272)
- 👾 Update AWS CloudWatch Logs Source to use AWS SDK v2 [#7271](https://github.com/vdesabou/kafka-docker-playground/issues/7271)
- 👾 Update AWS Kinesis source to use AWS SDK v2 [#7270](https://github.com/vdesabou/kafka-docker-playground/issues/7270)
- 👾 Update AWS Lambda sink to use AWS SDK v2 [#7269](https://github.com/vdesabou/kafka-docker-playground/issues/7269)
- 👾 update playground to CP 8.1.0 [#7230](https://github.com/vdesabou/kafka-docker-playground/issues/7230)
- 👾 Upgrade playground to CP 8.0.2 [#7217](https://github.com/vdesabou/kafka-docker-playground/issues/7217)
- 🧠⭐🧑‍💻 Add playground connector-plugin sourcecode and playground connector sourcecode commands [#7214](https://github.com/vdesabou/kafka-docker-playground/issues/7214)
- 👾⭐ Add fully managed MQTT Sink example [#7127](https://github.com/vdesabou/kafka-docker-playground/issues/7127)
- 👾 Update custom connector examples to use new Custom Connector Plugin CLI (ccpm) interface [#7029](https://github.com/vdesabou/kafka-docker-playground/issues/7029)

##### 🐛 Bugs

- 🐛 Control-center next gen broken with latest version [#7322](https://github.com/vdesabou/kafka-docker-playground/issues/7322)
- 🐛 connect/connect-jms-solace-sink false positive [#7291](https://github.com/vdesabou/kafka-docker-playground/issues/7291)
- 🧠 Show skipped test when playground test is run instead of failure [#7289](https://github.com/vdesabou/kafka-docker-playground/issues/7289)
- 🐛 Tests may fail when run in parallel due to shared resources [#7286](https://github.com/vdesabou/kafka-docker-playground/issues/7286)
- 🐛 connect/connect-ftps-sink/ftps-sink.sh should return 111 exit code [#7226](https://github.com/vdesabou/kafka-docker-playground/issues/7226)
- 🐛 issue with minimal supported connector version when CP 8.0 is not even used [#7215](https://github.com/vdesabou/kafka-docker-playground/issues/7215)
- 🐛 playground debug testssl not accepting all arguments [#7131](https://github.com/vdesabou/kafka-docker-playground/issues/7131)




## September 2025
##### 🌟 Enhancements

- 👾 Add redis UI to all redis examples using redis insignt [#7096](https://github.com/vdesabou/kafka-docker-playground/issues/7096)
- 👾⭐ Add fully-managed Redis Kafka Source connector example [#7095](https://github.com/vdesabou/kafka-docker-playground/issues/7095)
- 👾⭐ Add fully-managed Redis Kafka Sink connector example [#7093](https://github.com/vdesabou/kafka-docker-playground/issues/7093)
- 👾 Add config-<connector_class>.txt and config-<connector_class>.json in each connect example folder [#7033](https://github.com/vdesabou/kafka-docker-playground/issues/7033)
- 👾 Add AWSLambdaBasicExecutionRole policy in lambda sink examples to be able to view logging in Cloudwatch [#7026](https://github.com/vdesabou/kafka-docker-playground/issues/7026)
- 👾 Upgrade custom connector Apache Iceberg example to latest version [#7024](https://github.com/vdesabou/kafka-docker-playground/issues/7024)
- 🧠🤖⭐ Add playground CLI MCP server [#7013](https://github.com/vdesabou/kafka-docker-playground/issues/7013)
- 🧠 --container flag is now repeatable [#7012](https://github.com/vdesabou/kafka-docker-playground/issues/7012)
- 🧠 Add --task-id to playground connector restart [#7008](https://github.com/vdesabou/kafka-docker-playground/issues/7008)
- 👾 Upgrade Azure ServiceBus client to latest SDK [#7003](https://github.com/vdesabou/kafka-docker-playground/issues/7003)
- 👾⭐ Add example with playground connector connect-migration-utility migrate [#7002](https://github.com/vdesabou/kafka-docker-playground/issues/7002)
- 👾 replace gsutil by gloud storage [#6994](https://github.com/vdesabou/kafka-docker-playground/issues/6994)
- 👾 Add cflt_managed_id tag/label to azure examples [#6993](https://github.com/vdesabou/kafka-docker-playground/issues/6993)
- 👾 Add cflt_managed_id tag/label to gcp examples [#6991](https://github.com/vdesabou/kafka-docker-playground/issues/6991)
- 🧠 Add cflt_managed_id tags when using playground ec2 create [#6990](https://github.com/vdesabou/kafka-docker-playground/issues/6990)
- ⭐🧠 Add playground connector connect-migration-utility commands [#6981](https://github.com/vdesabou/kafka-docker-playground/issues/6981)
- 👾 Add oracle-readiness.sql to Oracle CDC 19 cdb and pdb examples [#6980](https://github.com/vdesabou/kafka-docker-playground/issues/6980)
- 🔐 Create S3 Sink AWS custom credentials example with 11.x [#6978](https://github.com/vdesabou/kafka-docker-playground/issues/6978)

##### 🐛 Bugs

- 🐛 playground topic display-consumer-offsets  is broken [#7054](https://github.com/vdesabou/kafka-docker-playground/issues/7054)
- 🐛 connector zip option is broken when used with menu [#7025](https://github.com/vdesabou/kafka-docker-playground/issues/7025)
- 🧠 playground connector status is only for one connector, when --connector is not provided [#7015](https://github.com/vdesabou/kafka-docker-playground/issues/7015)
- 🐛 Fix deprecation warnings in SFDC tests [#7014](https://github.com/vdesabou/kafka-docker-playground/issues/7014)




## August 2025
##### 🌟 Enhancements

- 🧠 Add playground connector oracle-cdc-xstream debug command [#6963](https://github.com/vdesabou/kafka-docker-playground/issues/6963)
- 🧠 Add playground connector oracle-cdc-xstream generate-report command [#6962](https://github.com/vdesabou/kafka-docker-playground/issues/6962)
- 👾 Adding cflt tags to lambda functions in lambda sink examples [#6959](https://github.com/vdesabou/kafka-docker-playground/issues/6959)
- 👾 pre-create table in dynamodb tests [#6954](https://github.com/vdesabou/kafka-docker-playground/issues/6954)
- 👾⭐ Add Fully Managed Mongo Sink example with MONGODB_SELF_MANAGED [#6947](https://github.com/vdesabou/kafka-docker-playground/issues/6947)
- 👾⭐ Add Fully Managed Mongo Source example with MONGODB_SELF_MANAGED [#6946](https://github.com/vdesabou/kafka-docker-playground/issues/6946)
- 🧠 --key is now optional when using --tombtone  with playground topic produce (generating records with both key and values as NULL) [#6941](https://github.com/vdesabou/kafka-docker-playground/issues/6941)

##### 🐛 Bugs

- 🧠 minimal supported connector version is not working with --conect-tag [#6953](https://github.com/vdesabou/kafka-docker-playground/issues/6953)


## July 2025
##### 🌟 Enhancements

- 🧠 Add fully managed logs to playground connector logs [#6917](https://github.com/vdesabou/kafka-docker-playground/issues/6917)
- 👾 Add onprem Debezium MariaDB example [#6900](https://github.com/vdesabou/kafka-docker-playground/issues/6900)
- 👾 Add AWS CloudWatch Logs example with custom aws credentials provider [#6899](https://github.com/vdesabou/kafka-docker-playground/issues/6899)
- 🧠 display information if tag is already installed when choosing cp version in playground menu [#6898](https://github.com/vdesabou/kafka-docker-playground/issues/6898)
- 🧠 add --connect-tag to playground update-version [#6897](https://github.com/vdesabou/kafka-docker-playground/issues/6897)
- 🧠 Add --connect-tag to playground run command [#6896](https://github.com/vdesabou/kafka-docker-playground/issues/6896)
- 🧠 Allow to enter any input in menu selection using 'option+enter' when selecting zip or jar [#6890](https://github.com/vdesabou/kafka-docker-playground/issues/6890)
- 🧠 Add documentation url to playground playground connector-plugin versions output [#6882](https://github.com/vdesabou/kafka-docker-playground/issues/6882)
- 👾⭐ Add MariaDB CDC Source (Debezium) Fully Managed example [#6879](https://github.com/vdesabou/kafka-docker-playground/issues/6879)
- 🗺️Region validation for both Confluent Cloud and Endpoint at the initial stages of connector being launched [#6867](https://github.com/vdesabou/kafka-docker-playground/issues/6867)
- 👾 Use CP 8.0.0 as default [#6680](https://github.com/vdesabou/kafka-docker-playground/issues/6680)

##### 🐛 Bugs

- 🐛 remove from playground topic produce and consume ERROR Reconfiguration failed: No configuration found for... [#6869](https://github.com/vdesabou/kafka-docker-playground/issues/6869)
- 🐛 check for Supported Connector Versions in Confluent Platform 8.0 is broken with CONNECTOR_ZIP [#6868](https://github.com/vdesabou/kafka-docker-playground/issues/6868)


## June 2025
##### 🌟 Enhancements

- 👾⭐ Add Fully Managed ClickHouse Sink Connector example [#6859](https://github.com/vdesabou/kafka-docker-playground/issues/6859)
- 👾 remove preview connectors from CI as they're no longer supported [#6858](https://github.com/vdesabou/kafka-docker-playground/issues/6858)
- 🧠⭐ Add playground debug jscissors command [#6852](https://github.com/vdesabou/kafka-docker-playground/issues/6852)
- 👾⭐ Add fully managed Couchbase Source Connector example [#6845](https://github.com/vdesabou/kafka-docker-playground/issues/6845)
- 👾⭐ Add fully managed Couchbase Sink Connector example [#6844](https://github.com/vdesabou/kafka-docker-playground/issues/6844)
- 👾 Add check for Supported Connector Versions in Confluent Platform 8.0 [#6843](https://github.com/vdesabou/kafka-docker-playground/issues/6843)
- 👾 Oracle Xstream: Validate prerequisites completion [#6835](https://github.com/vdesabou/kafka-docker-playground/issues/6835)
- 🧠 Add playground refresh-cp-docker-images [#6831](https://github.com/vdesabou/kafka-docker-playground/issues/6831)
- 🧠 Add playground remove-cp-docker-images [#6830](https://github.com/vdesabou/kafka-docker-playground/issues/6830)
- 🧠 Add playground connector-plugin display-last-updated in run command output for connector examples [#6827](https://github.com/vdesabou/kafka-docker-playground/issues/6827)
- 🧠 Add playground connector-plugin display-last-updated command [#6826](https://github.com/vdesabou/kafka-docker-playground/issues/6826)
- 👾 Handle kraft JMX [#6757](https://github.com/vdesabou/kafka-docker-playground/issues/6757)
- 🧠 Add playground tcp-proxy open-ui [#6662](https://github.com/vdesabou/kafka-docker-playground/issues/6662)

##### 🐛 Bugs

- 🐛 Cluster link metadata topic creation failed: [#6829](https://github.com/vdesabou/kafka-docker-playground/issues/6829)
- 🐛 remove jdbc-snowflake-source from CI as broken with CP 8.0 [#6824](https://github.com/vdesabou/kafka-docker-playground/issues/6824)
- 🐛 MQTT proxy is removed in CP 8.0 [#6823](https://github.com/vdesabou/kafka-docker-playground/issues/6823)
- 🐛 CP8 BasicAuth broken: replace org.eclipse.jetty.jaas.spi.PropertyFileLoginModule with org.eclipse.jetty.security.jaas.spi.PropertyFileLoginModule [#6760](https://github.com/vdesabou/kafka-docker-playground/issues/6760)
- 🐛 sql datagen missing in run menu for fully managed examples [#6759](https://github.com/vdesabou/kafka-docker-playground/issues/6759)
- 🐛 Remove monitoring interceptors when with CP 8+ [#6681](https://github.com/vdesabou/kafka-docker-playground/issues/6681)
- 🐛 playground schema get broken with CP 8.x [#6672](https://github.com/vdesabou/kafka-docker-playground/issues/6672)
- 🐛 oracle xstream failing with sed: can't read /etc/yum.repos.d/adoptium.repo [#6671](https://github.com/vdesabou/kafka-docker-playground/issues/6671)
- 🐛 Set group.coordinator.new.enable=false (CP 7.9.0 and 7.9.1 issue) [#6661](https://github.com/vdesabou/kafka-docker-playground/issues/6661)
- 🐛 WARNING: Azure CLI 2.74.0 is the final version available [#6660](https://github.com/vdesabou/kafka-docker-playground/issues/6660)



## May 2025
##### 🌟 Enhancements

- 🧠 Add playground container display-error-all-containers [#6653](https://github.com/vdesabou/kafka-docker-playground/issues/6653)
- ⭐💠 Use Control-Center Next-Gen 2.0 by default [#6623](https://github.com/vdesabou/kafka-docker-playground/issues/6623)
- 👾 Add Azure Cosmos DB Sink V2 Connector fully managed example [#6608](https://github.com/vdesabou/kafka-docker-playground/issues/6608)
- 👾 Add Azure Cosmos DB Source V2 Connector fully managed example [#6607](https://github.com/vdesabou/kafka-docker-playground/issues/6607)
- 👾 Set CP 7.9.1 as default tag [#6602](https://github.com/vdesabou/kafka-docker-playground/issues/6602)
- 🧠 Add playground open-changelog command [#6534](https://github.com/vdesabou/kafka-docker-playground/issues/6534)

##### 🐛 Bugs

- 🐛 egrep: warning: egrep is obsolescent; using ggrep -E [#6652](https://github.com/vdesabou/kafka-docker-playground/issues/6652)
- 🐛 connect-cdc-xstream-oracle19-source: 403 error when installing libaio [#6651](https://github.com/vdesabou/kafka-docker-playground/issues/6651)
- 🐛 playground stop is broken [#6647](https://github.com/vdesabou/kafka-docker-playground/issues/6647)
- 🐛 playground schema register --id does not work properly [#6641](https://github.com/vdesabou/kafka-docker-playground/issues/6641)
- 🐛 playground tcp-proxy start issue when used with CONNECTOR_TAG [#6639](https://github.com/vdesabou/kafka-docker-playground/issues/6639)
- 🐛 playground topic produce too slow when --nb-messages -1 [#6616](https://github.com/vdesabou/kafka-docker-playground/issues/6616)
- AWS adding tags (confluent specific only) [#6615](https://github.com/vdesabou/kafka-docker-playground/issues/6615)
- 🧹 remove occurences of confluentinc/cp-base-new and CP_BASE_IMAGE [#6612](https://github.com/vdesabou/kafka-docker-playground/issues/6612)
- 🐛 function handle_aws_credentials not working anymore with /home/runner/.aws/credentials file [#6606](https://github.com/vdesabou/kafka-docker-playground/issues/6606)
- 🐛 function maybe_create_image() not working with ubi9 base images when not using MAC OS [#6604](https://github.com/vdesabou/kafka-docker-playground/issues/6604)
- 🐛 STRING_TOO_LONG for PUSH_TOPICS_NAME [#6603](https://github.com/vdesabou/kafka-docker-playground/issues/6603)
- 🐛 playground ci-status duplicates when using playground run without full path [#6599](https://github.com/vdesabou/kafka-docker-playground/issues/6599)
- 🐛 playground run command always succeed even if test fails [#6598](https://github.com/vdesabou/kafka-docker-playground/issues/6598)
- 🐛 playground run does not show RESULT: FAILURE [#6597](https://github.com/vdesabou/kafka-docker-playground/issues/6597)
- 🐛 azure functions: Use node version 22 as 18 has reached end-of-life on 2025-04-30 and is no longer supported. [#6595](https://github.com/vdesabou/kafka-docker-playground/issues/6595)
- 🐛 Add --region in aws sqs commands to avoid issues [#6594](https://github.com/vdesabou/kafka-docker-playground/issues/6594)
- 🐛 remove connect-http-cdc-source as connector plugin is no longer available on hub [#6593](https://github.com/vdesabou/kafka-docker-playground/issues/6593)





## April 2025
##### 🌟 Enhancements

- 🧠 make container-kill-all-before-run default value to false [#6524](https://github.com/vdesabou/kafka-docker-playground/issues/6524)
- 🧠 add --open option to playground topic consume to dump all topic into a file and open it [#6441](https://github.com/vdesabou/kafka-docker-playground/issues/6441)
- 🧠 open file in playground run menu (and used with --open option) will also open docker compose file [#6433](https://github.com/vdesabou/kafka-docker-playground/issues/6433)
- 🧠 add --open-docker-compose option to playground open command [#6432](https://github.com/vdesabou/kafka-docker-playground/issues/6432)
- ⭐👾 Use Kraft automatically when CP 7.8+ or when ENABLE_KRAFT env variable is set [#6430](https://github.com/vdesabou/kafka-docker-playground/issues/6430)
- 🧠 Add ARM64 information in playground run menu preview and prevent example to be executed if no support [#6429](https://github.com/vdesabou/kafka-docker-playground/issues/6429)
- 👾 automatically do git pull in check_playground_version() (config check-repo-version) [#6420](https://github.com/vdesabou/kafka-docker-playground/issues/6420)
- 👾 Rename OmniSci sink connector to HEAVY-AI [#6417](https://github.com/vdesabou/kafka-docker-playground/issues/6417)
- 🧠 automatically open grafana in browser when --enable-jmx-grafana is used [#6415](https://github.com/vdesabou/kafka-docker-playground/issues/6415)
- 🧠 Add monthly ccloud costs at the end of playground run when ccloud example is executed [#6410](https://github.com/vdesabou/kafka-docker-playground/issues/6410)
- 🧠 Add playground ccloud-costs-history [#6409](https://github.com/vdesabou/kafka-docker-playground/issues/6409)
- ⭐👾 Add JDBC-based fully managed Snowflake Source fully managed example [#6408](https://github.com/vdesabou/kafka-docker-playground/issues/6408)
- ⭐🧠 Add playground command to get ccloud biling cost [#6406](https://github.com/vdesabou/kafka-docker-playground/issues/6406)
- ⭐👾 Add Fully Managed Oracle XStream CDC example [#6379](https://github.com/vdesabou/kafka-docker-playground/issues/6379)
- ⭐👾 Add Oracle XStream CDC example [#6378](https://github.com/vdesabou/kafka-docker-playground/issues/6378)

##### 🐛 Bugs

- 🐛 Parse error: bad character ' with ccloud-costs-history [#6523](https://github.com/vdesabou/kafka-docker-playground/issues/6523)
- 🐛 Storage account name must be between 3 and 24 characters in length when using latest-ubi8 tag [#6522](https://github.com/vdesabou/kafka-docker-playground/issues/6522)
- 🐛 playground topic consume --verbose is not showing command used [#6440](https://github.com/vdesabou/kafka-docker-playground/issues/6440)
- 🐛 Remove deprecated (removed in CP 8.x) --broker-list from examples [#6439](https://github.com/vdesabou/kafka-docker-playground/issues/6439)
- 🐛 CP 8.x : error to install tcpdump [#6437](https://github.com/vdesabou/kafka-docker-playground/issues/6437)
- 🐛 do not set Monitoring Interceptor when ccs is used [#6436](https://github.com/vdesabou/kafka-docker-playground/issues/6436)
- 🐛 fix broker-list is not a recognized option with CP 8.x [#6435](https://github.com/vdesabou/kafka-docker-playground/issues/6435)
- 🐛 do not set ConfluentMetricsReporter when ccs is used [#6434](https://github.com/vdesabou/kafka-docker-playground/issues/6434)


## March 2025
##### 🌟 Enhancements

- 🧠 automatically set ENABLE_JMX_GRAFANA (--enable-jmx-grafana) when using --enable-sql-datagen [#6400](https://github.com/vdesabou/kafka-docker-playground/issues/6400)
- 🧠 automatically enabling Grafana and  SQL Datagen injection (when applicable) when repro model name contains perf [#6399](https://github.com/vdesabou/kafka-docker-playground/issues/6399)
- 🧠 add metadata to  playground  tools read-avro-file and read-parquet-file [#6398](https://github.com/vdesabou/kafka-docker-playground/issues/6398)
- 🐳 Allow to override all CP images TAG [#6395](https://github.com/vdesabou/kafka-docker-playground/issues/6395)
- 🧠 playground schema derive-schema: handle non-minified json [#6394](https://github.com/vdesabou/kafka-docker-playground/issues/6394)
- 🎙️ Add AI generated podcast [#6374](https://github.com/vdesabou/kafka-docker-playground/issues/6374)
- 👾 Handle AWS_PROFILE in AWS examples [#6372](https://github.com/vdesabou/kafka-docker-playground/issues/6372)
- 👾 Add example for DataDog Logs Sink Connector [#6347](https://github.com/vdesabou/kafka-docker-playground/issues/6347)
- 🧠 ignore .git folder in playground ec2 local-to-ec2 and ec2-to-local [#6346](https://github.com/vdesabou/kafka-docker-playground/issues/6346)
- 👾 Remove Azure Data Lake Storage Gen1 [#6345](https://github.com/vdesabou/kafka-docker-playground/issues/6345)
- 🔐 Create SQS AWS custom credentials example with 2.x [#5174](https://github.com/vdesabou/kafka-docker-playground/issues/5174)

##### 🐛 Bugs

- 🧠 playground topic consume shows SLF4J: Class path contains multiple SLF4J bindings [#6344](https://github.com/vdesabou/kafka-docker-playground/issues/6344)
- 🐛 Azure Functions requires AZ_USER and AZ_PASS [#6343](https://github.com/vdesabou/kafka-docker-playground/issues/6343)


## February 2025
##### 🌟 Enhancements

- 👾 Add fully managed examples for HTTP Source and HTTP Source v2 without any auth [#6306](https://github.com/vdesabou/kafka-docker-playground/issues/6306)
- 👾 Add Fully Managed ServiceNow Source V2 Connector example [#6304](https://github.com/vdesabou/kafka-docker-playground/issues/6304)
- 🧠 better handling of –enable-multiple-brokers in case a container is down [#6303](https://github.com/vdesabou/kafka-docker-playground/issues/6303)
- 🧠 Add derive-schema option to playground topic produce [#6269](https://github.com/vdesabou/kafka-docker-playground/issues/6269)
- 👾 Update default TAG to 7.9.0 [#6268](https://github.com/vdesabou/kafka-docker-playground/issues/6268)
- 🧠 add playground schema derive-schema command [#6263](https://github.com/vdesabou/kafka-docker-playground/issues/6263)
- 🧠 remove SLF4J traces from topic produce [#6254](https://github.com/vdesabou/kafka-docker-playground/issues/6254)
- 🧠 playground connector restart is now available for fully managed connectors [#6253](https://github.com/vdesabou/kafka-docker-playground/issues/6253)
- 👾 Add missing ActiveMQ fully managed connector example [#6247](https://github.com/vdesabou/kafka-docker-playground/issues/6247)

##### 🐛 Bugs

- 🐛 Unable to update dynamic config [#6270](https://github.com/vdesabou/kafka-docker-playground/issues/6270)
- 🐛 remove netcat requirement in get_connect_url_and_security() [#6267](https://github.com/vdesabou/kafka-docker-playground/issues/6267)
- 🐛 flink_connectors variable is not set during playground container recreat [#6255](https://github.com/vdesabou/kafka-docker-playground/issues/6255)






## January 2025
##### 🌟 Enhancements

- 💫 failover to other connect worker rest api when  --enable-multiple-connect-workers is used [#6229](https://github.com/vdesabou/kafka-docker-playground/issues/6229)
- 🧹Use REST API readiness for waiting connect to start [#6226](https://github.com/vdesabou/kafka-docker-playground/issues/6226)
- 🧹 Add log.sensitive.data to all Oracle CDC examples [#6206](https://github.com/vdesabou/kafka-docker-playground/issues/6206)
- 🐳 Allow to override all CP images [#6187](https://github.com/vdesabou/kafka-docker-playground/issues/6187)
- 🐳 Allow to override CP_CONNECT_IMAGE [#6082](https://github.com/vdesabou/kafka-docker-playground/issues/6082)
- 🧠 playground topic produce --tombstone improvements [#6078](https://github.com/vdesabou/kafka-docker-playground/issues/6078)
- 🧠 playground topic produce: make nb_max_messages_to_generate configurable [#5976](https://github.com/vdesabou/kafka-docker-playground/issues/5976)
- 👾 Add fully managed s3 example with Confluent Cloud Provider Integration [#5952](https://github.com/vdesabou/kafka-docker-playground/issues/5952)
- 🧠 Add CI results when using playground run command [#5527](https://github.com/vdesabou/kafka-docker-playground/issues/5527)
- 👾 Make self-managed AWS examples working with short-lived credentials [#4894](https://github.com/vdesabou/kafka-docker-playground/issues/4894)

##### 🐛 Bugs

- 🐛 connector example not downloading plugin when open the file in editor is selected in menu [#6234](https://github.com/vdesabou/kafka-docker-playground/issues/6234)
- 🐛 Conduktor is broken [#6218](https://github.com/vdesabou/kafka-docker-playground/issues/6218)
- 🧠 flink_connectors variable warnings during playground stop [#6205](https://github.com/vdesabou/kafka-docker-playground/issues/6205)
- 🧠 issue when playground CLI is not in PATH [#6204](https://github.com/vdesabou/kafka-docker-playground/issues/6204)
- 🧠 playground connector create-or-update: --initial-state breaking connection.url and query [#6005](https://github.com/vdesabou/kafka-docker-playground/issues/6005)


## December 2024

- CLI:
  * Add schema metadata support to `playground schema register` [#6006](https://github.com/vdesabou/kafka-docker-playground/issues/6006)
  * `playground topic produce` `--tombstone` improvements [#6078](https://github.com/vdesabou/kafka-docker-playground/issues/6078)


## October 2024

- Add custom connector example for Tabular Iceberg sink [#5971](https://github.com/vdesabou/kafka-docker-playground/issues/5971)


## September 2024

- Add Fully Managed Google Cloud Functions Gen 2 Sink Connector[#5869](https://github.com/vdesabou/kafka-docker-playground/issues/5869)
- Add example for [kafka-connect-jsonata](https://github.com/rayokota/kafka-connect-jsonata) [#5756](https://github.com/vdesabou/kafka-docker-playground/issues/5756)
- Added Fully Managed HTTP Sink V2 Fully Managed example [#5885](https://github.com/vdesabou/kafka-docker-playground/issues/5885)
- Added Fully Managed HTTP Source V2 Fully Managed example [#5885](https://github.com/vdesabou/kafka-docker-playground/issues/5885)
- Added Fully Managed Datagen Source example [#5876](https://github.com/vdesabou/kafka-docker-playground/issues/5876)
- Add example for [jsonata](https://yokota.blog/2024/07/15/jsonata-the-missing-declarative-language-for-kafka-connect/) [#5756](https://github.com/vdesabou/kafka-docker-playground/issues/5756)
- Update playground to be compatible with CLI v4 [#5829](https://github.com/vdesabou/kafka-docker-playground/issues/5829)
- CLI:
  * Add --initial-state option to "playground connector create-or-update" [#5929](https://github.com/vdesabou/kafka-docker-playground/issues/5929)
  * Add option to skip "The current repo version is older than ..." [#5874](https://github.com/vdesabou/kafka-docker-playground/issues/5874) 
  * Provide option to skip killing all the containers for playground run [#5927](https://github.com/vdesabou/kafka-docker-playground/issues/5927)
  * add `--histo` and `--live` option to playground debug heap-dump [#5814](https://github.com/vdesabou/kafka-docker-playground/issues/5814)


## July 2024

- Added Fully Managed Amazon DynamoDB CDC Source Connector [#5749](https://github.com/vdesabou/kafka-docker-playground/issues/5749)
- Added [Debezium CDC source connector metrics](https://debezium.io/documentation/reference/stable/connectors/mysql.html#mysql-monitoring) to JMX Grafana dashboard [#5721](https://github.com/vdesabou/kafka-docker-playground/issues/5721)
- CLI:
  * 🔥 Added `playground ec2` [command](/playground%20ec2) [#5730](https://github.com/vdesabou/kafka-docker-playground/issues/5730) to create and manage AWS EC2 instances (using Cloud Formation) to run
  kafka-docker-playground. 🪄 Open EC2 instances directly in Visual Studio code using Remote Development (over SSH). This is replacing Alfred workflow which was available earlier.

## June 2024

- CLI:
  * Added `playground container set-environment-variables` command [#5712](https://github.com/vdesabou/kafka-docker-playground/issues/5712)
  * Added `playground cleanup-cloud-details` [#5692](https://github.com/vdesabou/kafka-docker-playground/issues/5692)
  * Added `playground connector offsets get-offsets-request-status` [#5691](https://github.com/vdesabou/kafka-docker-playground/issues/5691)
  * 🔥 Added support for [Create connectors with offsets](https://docs.confluent.io/cloud/current/connectors/offsets.html#create-connectors-with-offsets) for fully managed connectors with `--offsets` option [#5689](https://github.com/vdesabou/kafka-docker-playground/issues/5689) in `playground connector create-or-update`
  * Added `max-wait` option to `playground connector show-lag`
  * Added [playground tools read-parquet-file](/playground%20tools%20read-parquet-file) command [#5682](https://github.com/vdesabou/kafka-docker-playground/issues/5682)
  * Added [playground tools read-avro-file](/playground%20tools%20read-avro-file) command [#5681](https://github.com/vdesabou/kafka-docker-playground/issues/5681)
- Add [Mongo source and sink JMX metrics](https://www.mongodb.com/docs/kafka-connector/current/monitoring/#sink-connector-jmx-metrics) to JMX Grafana dashboard [#5720](https://github.com/vdesabou/kafka-docker-playground/issues/5720)
* Add onprem HTTP source connector example [#5727](https://github.com/vdesabou/kafka-docker-playground/issues/5727)
* Add Fully Managed HTTP sink example with MTLS Auth [#5668](https://github.com/vdesabou/kafka-docker-playground/issues/5668)
* Removed cp-ansible-playground examples [#5694](https://github.com/vdesabou/kafka-docker-playground/issues/5694)

## May 2024

- CLI:
  * Add playground debug java-debug [#5663](https://github.com/vdesabou/kafka-docker-playground/issues/5663)
  * 🔥 Added [playground tcp-proxy](/playground%20tcp-proxy) CLI command to simulate TCP connection issues (reset,delay,throttle,corrupt) using emicklei/zazkia (https://github.com/emicklei/zazkia) TCP proxy
  * Add [playground container change-jdk](/playground%20container%20change-jdk) CLI command [#5584](https://github.com/vdesabou/kafka-docker-playground/issues/)
  * Created video: Overview of [playground topic produce](/playground%20topic%20produce) CLI command:

<iframe width="560" height="315" src="https://www.youtube.com/embed/mbzHCewG_XE?si=J-bWKaH7ZoL6oPgt" title="YouTube video player" frameborder="0" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture; web-share" referrerpolicy="strict-origin-when-cross-origin" allowfullscreen></iframe>

  * Added `--delete-topic` flag to `playground topic produce` (❌ Delete topic and associated schema/subject if applicable before producing data.)
  * Added `--consume` flag to `playground topic produce` (📥 After producing, directly consume topic)
  * Added lcc id in `playground connector status` when fully managed connector is used
- Add source and sink rabbitmq FM examples with SSL [#5664](https://github.com/vdesabou/kafka-docker-playground/issues/5664)
- Add sink rabbitmq example with SSL [#5666](https://github.com/vdesabou/kafka-docker-playground/issues/5666)
- Enable multiple connect workers to work with every environment (not only plaintext) [#5612](https://github.com/vdesabou/kafka-docker-playground/issues/5612)
- Enable multiple brokers to work with every environment (not only plaintext) [#5613](https://github.com/vdesabou/kafka-docker-playground/issues/5613)

## April 2024

- CLI:
  * 🔥 Added support for [Manage Offsets for Fully-Managed Connectors](https://docs.confluent.io/cloud/current/connectors/offsets.html) in [playground connector offsets](https://kafka-docker-playground.io/#/playground%20connector%20offsets) commands
  * Added `playground connector open-in-confluent-cloud` (🤖 Open Fully Managed connector in Confluent Cloud dashboard)
  * Added `playground connector logs` command. This is basically a shortcut for `playground container logs --container connect`. It does not work for Fully Managed connectors, except if you're a Confluent employee, this will open log in our internal tools (make sure to follow this first https://github.com/confluentinc/kafka-docker-playground-internal#how-to-use)
- Added <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/tabular.png" width="15"> [Apache Iceberg Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-iceberg-sink)
- Added Fully Managed connectors (also in CI):
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/aws_redshift.png" width="15"> [Amazon Redshift Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-redshift-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/azure_functions.png" width="15"> [Azure Functions Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-functions-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/bigquery.png" width="15"> [Google BigQuery (Legacy) Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-bigquery-legacy-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/bigquery.png" width="15"> [Google BigQuery V2 Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-bigquery-v2-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/blob_storage.png" width="15"> [Azure Blob Storage Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-blob-storage-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/cloud_functions.png" width="15"> [Google Cloud Functions Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-cloud-functions-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/cloudwatch_logs.svg" width="15"> [Amazon CloudWatch Logs Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-cloudwatch-logs-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/cloudwatch_logs.svg" width="15"> [Amazon CloudWatch Metrics Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-cloudwatch-metrics-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/cosmosdb.png" width="15"> [Azure Cosmos DB Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-cosmosdb-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/cosmosdb.png" width="15"> [Azure Cosmos DB Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-cosmosdb-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/data_lake_gen1.png" width="15"> [Azure Data Lake Storage Gen2 Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-data-lake-storage-gen2-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/dynamodb.svg" width="15"> [Amazon DynamoDB Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-dynamodb-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/gcp_bigtable.png" width="15"> [Google Cloud BigTable Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-bigtable-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/gcp_pubsub.png" width="15"> [Google Cloud Pub/Sub Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-pubsub-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/gcs.png" width="15"> [Google Cloud Storage Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-gcs-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/gcs.png" width="15"> [Google Cloud Storage Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-gcs-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/http.png" width="15"> [HTTP Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-http-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/influxdb.svg" width="15"> [InfluxDB 2 Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-influxdb2-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/influxdb.svg" width="15"> [InfluxDB 2 Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-influxdb2-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/kinesis.svg" width="15"> [Amazon Kinesis Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-kinesis-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/lambda.svg" width="15"> [AWS Lambda Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-lambda-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mqtt.png" width="15"> [MQTT Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-mqtt-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mysql.png" width="15"> [Debezium CDC MySQL Legacy Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-mysql-legacy-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mysql.png" width="15"> [Debezium CDC MySQL V2 Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-mysql-v2-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mysql.png" width="15"> [JDBC MySQL Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-mysql-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mysql.png" width="15"> [JDBC MySQL Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-mysql-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/oracle_12.jpg" width="15"> [JDBC Oracle 19c Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-oracle19-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/postgresql.png" width="15"> [Debezium CDC PostgreSQL Legacy Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-postgresql-legacy-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/postgresql.png" width="15"> [Debezium CDC PostgreSQL V2 Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-postgresql-v2-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/postgresql.png" width="15"> [JDBC PostGreSQL Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-postgresql-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [SalesForce PushTopics Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-pushtopics-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [SalesForce SObject Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-sobject-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/search.png" width="15"> [Azure Cognitive Search Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-cognitive-search-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/service_bus.png" width="15"> [Azure Service Bus Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-service-bus-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sql_data_warehouse.png" width="15"> [Azure Synapse Analytics Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-synapse-analytics-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sql_server.png" width="15"> [Debezium CDC Microsoft SQL Server Legacy Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-sqlserver-legacy-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sql_server.png" width="15"> [Debezium CDC Microsoft SQL Server V2 Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-debezium-sqlserver-v2-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sqs.svg" width="15"> [Amazon SQS Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-aws-sqs-source)
  * <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/blob_storage.png" width="15"> [Azure Blob Storage Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-blob-storage-source)
  * <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/spanner.png" width="15"> [Google Cloud Spanner Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-spanner-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/datadog.png" height="15"> [Datadog Metrics Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fully-managed-datadog-metrics-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/github.png" width="15"> [Github Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-github-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/jira.png" width="15"> [JIRA Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jira-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sql_server.png" width="15"> [JDBC Microsoft SQL Server Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-sqlserver-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mongodb.png" width="15"> [MongoDB Atlas Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-mongodb-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mongodb.png" width="15"> [MongoDB Atlas Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-mongodb-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sql_server.png" width="15"> [JDBC Microsoft SQL Server Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-sqlserver-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/zendesk.png" width="15"> [Zendesk Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-zendesk-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [SalesForce Bulk API Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-bulkapi-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [SalesForce Bulk API 2.0 Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-bulkapi-2-0-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [SalesForce Bulk API 2.0 Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-bulkapi-2-0-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/salesforce.png" height="15"> [Salesforce Platform Event Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-salesforce-platform-events-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/servicenow.png" width="15"> [ServiceNow Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-servicenow-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/servicenow.png" width="15"> [ServiceNow Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-servicenow-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/splunk.png" width="15"> [Splunk Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-splunk-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/solace.png" width="15"> [Solace Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-solace-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/opensearch.png" width="15"> [OpenSearch Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-opensearch-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/sftp.png" width="15"> [SFTP Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-sftp-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/redis.png" width="15"> [Redis Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-redis-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/rabbitmq.svg" width="15">  [RabbitMQ Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-rabbitmq-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/pagerduty.png" width="15"> [PagerDuty Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-pagerduty-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/mysql.png" width="15"> [JDBC MySQL Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-mysql-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/postgresql.png" width="15"> [JDBC PostGreSQL Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-postgresql-source)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/oracle_12.jpg" width="15"> [JDBC Oracle 19c Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-oracle19-sink)
  - <img src="https://github.com/vdesabou/kafka-docker-playground/raw/master/images/icons/azure_loganalytics.png" width="15"> [Azure Log Analytics Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-azure-log-analytics-sink)

## March 2024

- CLI:
  * Added `--skip-automatic-connector-config` flag to `create-or-update-connector` to skip automatic configuration when `--environment` flag is used (only useful to reproduce issues)
  * Added generic flag `--output-level`
  * Added `--no-null` flag to `playground topic produce`, see example https://github.com/vdesabou/kafka-docker-playground/issues/5285#issue-2162976678
  * Added `--id` flag to `playground get schema` command
  * `playground connector log-level` also set `org.apache.kafka.connect.runtime.WorkerSinkTask` for sink and `org.apache.kafka.connect.runtime.WorkerSourceTask` for source connectors
* Added Fully Managed [Oracle Database Source (JDBC)](https://github.com/vdesabou/kafka-docker-playground/blob/master/ccloud/fm-jdbc-oracle19-source/fully-managed-jdbc-oracle19-source.sh), also with SSL.
* Added [JMS source with Active MQ](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jms-active-mq-source)
* Added [Schema references](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/schema-references)
  
## February 2024

- CLI:
  * 🔥 Added interactive mode with `playground update-version`
  * Added [playground connector offsets](/playground%20connector%20offsets) commands `get`, `reset` and `alter` for source and sink connectors including First-class offsets (KIP-875)!
  * Added `playground cleanup-cloud-resources` 🧹 Cleanup cloud resources that were created by running examples from the playground
  * 🔥 Added interactive mode with `playground re-run` and `playground repro bootstrap`
  * 🔥 Added interactive mode when `playground run` is executed without providing `--file`
  * removed `playground start-environment` in favor of interactive `playground run`
  * adding `--id` to `playground schema delete` and `playground schema register`
  * `--tag`, `cluster-name` and `cluster-environment` have now completion with fzf
  * `playground run-ccloud` has been removed, use `playground run` instead
  * `playground connector show-lag`: removed `--wait-for-zero-lag` flag, it will always wait for lag to becomes 0
  * `playground repro boostrap`: --file is now optional (if not set, currently running example is used)
  * Added `--vvv` (or `-v`) generic flag to activate verbose mode (example `playground --vvv status`))
  * Removed `playground fully-managed-connector` (handle transparently by `playground connector`)
  * Improved `playground connector show-lag`
  * Deprecated playground repro bootstrap `--producer` flag in favor of `playground topic produce`: flags are now hidden. Instructions are [here](/legacy-java-producer) if you still want to use it

[![asciicast](https://asciinema.org/a/635654.svg)](https://asciinema.org/a/635654)

* Added [JDBC source with Azure Synapse Analytics](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jdbc-azure-synapse-analytics-source)
* Added [Fully Managed GCP BigQuery Sink V2](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-gcp-bigquery-v2-sink)
* Added [Fully Managed JDBC MySQL Source connector](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-jdbc-mysql-source)

## January 2024

- CLI:
  * 🔥 if `--connector-tag` is set to `" "`, it will allow you to select version dynamically ! See [example](https://asciinema.org/a/633205)
  * Added [playground connector-plugin versions](/playground%20connector-plugin%20versions) command
  * Added [playground remove-all-docker-images](/playground%20remove-all-docker-images) command
  * 🔥 Add [playground connector select-config](/playground%20connector%20select-config) to easily select config from all possible configuration parameters of connector ! Tip: use <tab> to select multiple config at once ! See [example](https://asciinema.org/a/633314)
  * Added `--only-show-json` to `connector show-config-parameters` command in order to list of all available parameters for connector (with default value when applicable)
  * Added `playground connector open-docs` command
  * Connector config is copied to the clipboard (MacOS only) when calling `playground connector create-or-update` and `playground connector status`

* Added [See TLS traffic with mitmproxy](/reusables?id=%f0%9f%95%b5%ef%b8%8f%e2%99%82%ef%b8%8f-see-tls-traffic-with-mitmproxy)
* Added [Custom Connector with S3 sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/custom-connector-connect-aws-s3-sink)
* Added [HBase sink example with kerberos](https://github.com/vdesabou/kafka-docker-playground/blob/master/connect/connect-hbase-sink/hbase-sink-kerberos.sh)

## December 2023

- CLI:
  * 💫 Any connector example can be run as *self-managed* by using `--environment ccloud` option when running it with [playground run](/playground%20run) command ! This is also the case for any other [environment](/content?id=%f0%9f%94%90-environments)
  * Added [playground switch-ccloud](/playground%20switch-ccloud) to quickly switch to ccloud environment and [playground switch-back](/playground%20switch-back) to switch back to original environment
  * [playground topic delete](/playground%20topic%20delete) now also delete associated schema/subject (use `skip-delete-schema` to disable)
  * Added `--all` flag to [playground connector plugins](/playground%20connector%20plugins)
  * Added [playground history](/playground%20history) command
  * Added `--validate` to `playground connector create-or-update`

## November 2023

- CLI:
  * Added [playground connector-plugin search-jar](/playground%20connector-plugin%20search-jar) command
  * Added `--enable-rest-proxy` flag to run, re-run, start-environment and repro bootstrap commands
  * Added [playground connector stop](/playground%20connector%20stop) command 
  * `--nb-messages` for [playground topic produce](/playground%20topic%20produce): if you set it to -1, an infinite number of records will be sent by batches of 300000 records
  * `--key` for [playground topic produce](/playground%20topic%20produce) can now use same input parameters as `--value`
  * Added [playground start-environment](/playground%20start-environment) command
  * `--pipeline` flag for `playground repro bootstrap` command is now repeatable, meaning you can create a pipeline from one source connector to multiple sink connectors !

## October 2023

* Added JDBC MariaDB [Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jdbc-mariadb-source) and [Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jdbc-mariadb-sink) examples (🙏 @pulkitnt)
* HTTP sink examples ([no-auth](https://github.com/vdesabou/kafka-docker-playground/blob/master/connect/connect-http-sink/http_no_auth.sh) and [Oauth2](https://github.com/vdesabou/kafka-docker-playground/blob/master/connect/connect-http-sink/http_oauth2_auth.sh)) have endpoints to set response error code, add delay and set response body
* Added [Shell Script Command Completion Visual Studio Code extension](/cli?id=%f0%9f%aa%84-setup-shell-script-command-completion-visual-studio-code-extension)
![vscode-extension](./images/vscode-extension.gif)
* Added [🎏 KSQL examples](/content?id=%f0%9f%8e%8f-ksql) (🙏 @jocelyndrean and @SamiShaikh)
* Improved JMX Grafana [dashboard](/how-to-use?id=grafana-dashboards):
  * List of provided dashboards:
     - Confluent Platform overview 🆕
     - Zookeeper cluster 🆕
     - Kafka cluster
     - Kafka topics 🆕
     - Kafka quotas 🆕
     - Schema Registry cluster 🆕
     - Kafka Connect cluster
     - ksqlDB cluster 🆕
     - Kafka Clients 🆕
     - Kafka lag exporter
     - Cluster Linking 🆕
     - Kafka streams RocksDB 🆕
     - Oracle CDC source Connector 🆕
- CLI:
  * Added `--subject` flag to `playground topic consume` command (useful when data was produced with --value-subject-name-strategy other than TopicNameStrategy)
  * Added `playground topic list` command
  * Displaying schema with `playground topic consume` command
  * Added `--max-characters` flag to `playground topic consume` command
  * 🔥 Added [playground update-version](/playground%20update-version): you can now change cp version and/or connector(s) version(s) while running an example
  * Added [playground status](/playground%20status) command


## September 2023

* Added [Debezium CDC example with Oracle 19c](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-debezium-oracle19-source)
* Added [How to write connect logs to a kafka topic](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/write-logs-to-topic)
* Added [MQTT Proxy example](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/mqtt-proxy) with SASL_PLAINTEXT
- CLI:
  * Added `repro export` and `repro import`
  * Added `--validate` flag to `playground topic produce` command
  * Added `--producer-property` (can be set multiple times) to `playground topic produce` command
  * Added `--record-size` to `playground topic produce` command
  * Added `alter topic` command
  * Added `debug generate-diagnostics` command

## August 2023

* Added [MQTT Proxy example](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/mqtt-proxy)
* Oracle 19 examples are now supported on M1 chip (ARM64) Mac
- CLI:
  * Added `connector show-config` 
  * Renamed `playground bootstrap-reproduction-model` to `playground repro bootstrap`


## July 2023

- Added ssl examples for mongo source and sink
- Added [JDBC Google BigQuery Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jdbc-gcp-bigquery-source)
- CLI:
  * Added `--compatibility` to `topic produce` [command](/cli?id=%f0%9f%93%a5-produce)
  * Only show fzf preview when terminal is wide enough
  * Added `debug flight-recorder`
  * Added `connector show-config-parameters` command
  * Added `open-docs` command
  * Added `debug block-traffic`
  * Added `debug testssl`
  * Added `--generate-only` and `--force-value` to `topic produce` [command](/cli?id=%f0%9f%93%a5-produce)
  * Added `--headers` to `topic produce` [command](/cli?id=%f0%9f%93%a5-produce)

## June 2023

- Added [Lenses JMS source for ActiveMQ](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-lenses-active-mq-source)
- Add [Oracle CDC JMX metrics](https://docs.confluent.io/kafka-connectors/oracle-cdc/current/oracle-metrics.html) to JMX Grafana dashboard
- CLI: 
  * Added `debug thread-dump`
  * Added `--tail` option to `topic consume`
  * 🔥 Added `topic produce` [command](/cli?id=%f0%9f%93%a5-produce)
  * Added `topic create` and `topic delete` commands
  * Added `--verbose` flag for produce and consume
- Added [SSL example](https://github.com/vdesabou/kafka-docker-playground/blob/master/connect/connect-rabbitmq-source/rabbitmq-source-ssl.sh) for RabbitMQ source

## May 2023

- Use `playground topic consume` in all examples (bash version 4 or higher is now required to use playground)
- ACADEMY:
  * Avro Converter: Unknown magic byte
  * InsertField SMT: DataException: Only Struct objects supported (sink connector)
  * InsertField SMT: DataException: Only Struct objects supported (source connector)
  * InsertField SMT: adding topic, offset and partition not working
- CLI: 
  * Add latest version from hub in `playground connector versions` command 
  * Added `--expected-messages` to `topic consume`
  * `repro bootstrap`: `--producer-schema-key` and `--producer-schema-value` will now open text editor: Copy and paste the schema you want to use for the key/value, save and close the file to continue, it will automatically make required changes
  * `--topic` is now optional for all [Topics commands](/cli?id=%f0%9f%97%b3-topics-commands) ! By default it will loop on all non-internal topics
- [🧠 CLI](/cli) is now version 1.0.0
- Added 🔍 [ksqlDB Schema Inference with ID](https://github.com/vdesabou/kafka-docker-playground/tree/master/ksqldb/schema-inference-with-id) (🙏 @danielpetisme)

## April 2023

- Added 🖇️ [Monitoring cluster linking](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/monitoring-cluster-linking) (🙏 @danielpetisme)
- Added 🤿 [Anonymous SR-example with RBAC](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/rbac-with-anonymous-sr) (🙏 @Schm1tz1)
- Added 🧢 [RBAC with SR Basic Auth and ACLs](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/rbac-with-sr-basic-auth-acl) (🙏 @Schm1tz1)
- Added `--producer-schema-key` and `--producer-schema-value` to `playground repro bootstrap`
- Added 🌪️ SQL Datagen tool for [PostgreSQL](/reusables?id=%f0%9f%91%89-postgresql) examples
- Added 🌪️ SQL Datagen tool for [MySql](/reusables?id=%f0%9f%91%89-mysql) examples
- Added 🌪️ SQL Datagen tool for [Microsoft Sql Server](/reusables?id=%f0%9f%91%89-microsoft-sql-server) examples
- Added 📛 [Pyroscope](https://pyroscope.io/docs/) to JMX Grafana
- Added CLI command `playground get-all-schemas` to get all schemas versions for all subjects.
- Added CLI command `playground topic consume` to consume topic without even needing to specify any config.
- Added CLI command `re-run` to re-run last example
- Added [Recovery from schema hard deletion](https://github.com/vdesabou/kafka-docker-playground/tree/master/other/recover-from-schema-hard-deletion) (🙏 @danielpetisme)
- Added AWS Lambda sink [with custom STS credentials provider](https://github.com/vdesabou/kafka-docker-playground/blob/master/connect/connect-aws-lambda-sink/lambda-sink-assuming-iam-role-with-custom-aws-credential-provider.sh)
- Added [Fully Managed SFTP source](https://github.com/vdesabou/kafka-docker-playground/tree/master/ccloud/fm-sftp-source) example
- Added [JDBC Amazon Redshift Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-jdbc-aws-redshift-sink) example
- Added [🏎️ Start an example with CLI](/#/how-to-use?id=%f0%9f%a7%a0-with-cli) using `playground run` command
- Added [👉 MQTT](/#/reusables?id=%f0%9f%91%89-mqtt) performances injection tool
- Added [🌍 Debug HTTP sink](/#/reusables?id=%f0%9f%8c%8d-debug-http-sink)

## March 2023

- No more using `vdesabou/kafka-docker-playground-connect` image [#3564](https://github.com/vdesabou/kafka-docker-playground/issues/3564)
- Added Google Cloud Pub/Sub Group Kafka Connector [Source](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-gcp-google-pubsub-source) and [Sink](https://github.com/vdesabou/kafka-docker-playground/tree/master/connect/connect-gcp-google-pubsub-sink) connectors examples
- Added `--pipeline` flag option to `playground repro bootstrap` command: [🧑‍ How to build a pipeline](/reusables?id=%f0%9f%94%9b-how-to-build-a-pipeline) is now fully automated !
- Added `--custom-smt` flag option to `playground repro bootstrap` command.
- Added [🔂 Standalone connector examples](/content)
- Added [🧑‍💻 M1 chip (ARM64) Mac Support](/how-to-use?id=%f0%9f%a7%91%f0%9f%92%bb-m1-chip-arm64-mac-support) section
- Added [🧑‍🎓 Academy](/academy) section

## February 2023

- Added [🧠 CLI](/cli)
- Changed [🔐 Proxy with BASIC authentication](/reusables?id=%f0%9f%94%90-proxy-with-basic-authentication) to use [ubuntu/squid](https://hub.docker.com/r/ubuntu/squid) as nginx example was broken

## January 2023

- Added [🏎️ Performance testing](/reusables?id=%f0%9f%8f%8e%ef%b8%8f-performance-testing)
- Added [🕸️ Debug ServiceNow or Salesforce](/reusables?id=%f0%9f%95%b8%ef%b8%8f-debug-servicenow-or-salesforce)
- Added [↔️ Default Connect converter used](/how-it-works?id=%e2%86%94%ef%b8%8f-default-connect-converter-used)
- Added [🧙 How to install other connectors](/reusables?id=%f0%9f%a7%99-how-to-install-other-connector)
- Added [🧑‍ How to build a pipeline](/reusables?id=%f0%9f%94%9b-how-to-build-a-pipeline)

## December 2022

- Improved [♨️ Java producers](/reusables?id=%e2%99%a8%ef%b8%8f-java-producers) section with more explanations on environment variables that can be used.
- Added [🎁 Tips & Tricks](/tips-and-tricks)

## November 2022

- Added [🛩️ Flight Recorder](/reusables?id=%f0%9f%9b%a9%ef%b8%8f-flight-recorder)
- Added [👻 Heap Dump](/reusables?id=%f0%9f%91%bb-heap-dump)
- Added [🎯 Thread Dump](/reusables?id=%f0%9f%8e%af-thread-dump)

## January 2022

- Added [🛠 Bootstrap reproduction model](/reusables?id=%F0%9F%9B%A0-bootstrap-reproduction-model)

## October 2021

- Initial release 🥳
