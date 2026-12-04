# playground repro bootstrap

🛠 Bootstrap reproduction model, just run `<playground repro bootstrap>` !

🔥 HIGHLY RECOMMENDED: start in interactive mode by simple running `<playground repro bootstrap>` !

👉 Check documentation https://kafka-docker-playground.io/#/toolkit-reproduction-models?id=%f0%9f%9b%a0-bootstrap-reproduction-model

## Usage

```bash
playground repro bootstrap [OPTIONS]
```

## Options

#### `--file, -f FILE`

🔖 Example file to use as basis, if not set, currently running example is used

❕ It must be absolute full path

With `--config` and without `--file`, the example is picked from the  
connector.class of the config.

🎓 Tip: use `<tab>` completion to trigger fzf completion

#### `--description, -d DESCRIPTION`

💭 Description for the reproduction model

#### `--expected EXPECTED`

🎯 Expected behaviour, written in the '# 🎯 expected:' line of the header

Asked after the description in interactive mode. Update it later with  
`playground repro status --expected`.

#### `--actual ACTUAL`

💥 Actual behaviour (the problem), written in the '# 💥 actual:' line of the header

Asked after the description in interactive mode. Update it later with  
`playground repro status --actual`.

#### `--jira JIRA`

🎫 Jira of the problem, written in the '# 🎫 jira:' line of the header

A key (CC-1234) becomes its https://confluentinc.atlassian.net/browse/ link.

#### `--config CONFIG-FILE`

📄 Connector config the customer sent, put in the model in place of the one of the example

Any format of `playground connector convert`: a JSON config, a REST  
API dump, a CFK Connector or Strimzi KafkaConnector resource, a  
terraform confluent_connector, a connect-standalone .properties.

- without `--file`, the example to start from is the one that deploys

the same connector.class, ranked with the words of the class and  
of the config (the database of a jdbc url, the auth type…): the  
best one with `--no-run`, a list to pick from otherwise

- the connector heredoc of the example that deploys the same class

(else the first one) is replaced with the config, adapted to the  
playground like `playground connector create-or-update` does  
(bootstrap servers, schema registry, license, replication  
factors); the connector keeps the name of the example

- its secrets, masked values, config providers and terraform

references become variables, checked at the top of the model so  
that `playground run` loads them from `playground secrets`

In interactive mode (no `--file`, no `--config`), the first menu asks  
whether to start from an example or from a connector config: the  
files that hold a connector config are listed, newest first, from  
the folders of `playground config folder_zip_or_jar` and the current  
folder (3 levels deep) and from ~/Downloads and ~/Desktop (5 levels  
deep, for archived downloads and SendSafely folders). When none is  
found, type, paste or drag the path of the file.

🎓 Tip: use `<tab>` completion to trigger fzf completion

🎓 Tip: then compare the running connector with the customer file:  
`playground connector diff --connector <c> --file <file>`

#### `--config-connector CONNECTOR`

🔗 With `--config`, the connector to pick when the file holds several (REST dump, several resources)

#### `--custom-smt`

🔧 Add a custom SMT (which is a no-op)

#### `--connector-plugin CONNECTOR-PLUGIN`

🔌 Add Connector plugin to `CONNECT_PLUGIN_PATH`

owner/name of a Confluent Hub plugin (for example confluentinc/connect-transforms), installed at its latest version: a version is refused here, pin it with `--connector-tag` of playground run (one version per plugin, in the order of `CONNECT_PLUGIN_PATH`)

🎓 Tip: use `<tab>` completion to trigger fzf completion

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--pipeline SINK_FILE`

🔗 Sink example to chain after the example of `--file`, in one model. Repeat it for several sinks.

`--file` is a source example (source -\> sinks), or a sink example (fan-out: its producer feeds the other sinks too). All self-managed (connect/) or all fully managed (ccloud/fm-\*).

For each sink: its producers are removed, it reads the topic of the base example (the old topic name is replaced in its checks too), its converters (or input.data.format) are the ones of the base, a duplicated connector name is renamed, the docker compose services are added (lists such as volumes are joined), and the compatibility rules apply (ExtractNewRecordState for a Debezium envelope, warnings for a schemaless source into a sink that needs a schema...). A self-managed storage sink (S3, GCS, Azure Blob, HDFS) gets flush.size=1, so that the few records of the base example are written to files (a warning for a fully managed one: 1000 minimum). After the sink connector, the model waits until it has consumed every record (playground connector show-lag, so a storage sink that writes nothing fails the model); the checks of the sink example follow under set +e. The chain is written in the header (# 🔗 pipeline:).

❕ It must be absolute full path.

🎓 Tip: use `<tab>` completion to trigger fzf completion, or pick the examples in the pipeline builder page (playground repro pipeline-builder)

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Conflicts With: | `--producer`

#### `--pipeline-topic TOPIC`

🗳 Topic the sinks of `--pipeline` read

Default: the topic the source example checks (playground topic consume `--topic` ...), else its kafka.topic. Needed when the source writes several topics or builds the name at run time.

#### `--pipeline-step STEP`

⚙️ Processing step between the source and the sinks of `--pipeline` (self-managed only)

ksqldb: ksqlDB is enabled, a stream reads the topic of the source and writes `<topic>`_ksqldb, the topic the sinks read. The values need a schema (Avro, Protobuf or JSON Schema).

flink: a Flink cluster is started (plaintext environment), and a job copies the topic of the source to `<topic>`_flink, the topic the sinks read: INSERT INTO pipeline_step SELECT \* FROM pipeline_source, the two tables written at run time from the Avro value schema of the source (playground flink table-ddl). The values must be Avro; the records of `<topic>`_flink have no key.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `ksqldb`, `flink`

#### `--no-run`

🛑 Only generate the reproduction model files, then exit

Skips opening the generated file in the editor and running it, so  
the running environment is left untouched.

🎓 Tip: use it in scripts and from AI agents, together with `--file` and `--description`

## Examples

```bash
playground repro bootstrap (interactive mode)
```

```bash
playground repro bootstrap -f "$PWD/connect/connect-http-sink/http_no_auth.sh" -d "123456 dlq not working" --no-run
```

```bash
playground repro bootstrap --config ~/Downloads/customer-connector.yaml -d "123456 dlq not working" --no-run
```

```bash
playground repro bootstrap -f "$PWD/connect/connect-http-sink/http_no_auth.sh" -d "123456 dlq not working" --expected "bad records go to the DLQ" --actual "the task fails with Unknown magic byte" --jira CC-1234 --no-run
```

```bash
playground repro bootstrap -f "$PWD/connect/connect-debezium-mysql-source/debezium-mysql-source.sh" -d "123456 cdc to postgres and s3" --pipeline "$PWD/connect/connect-jdbc-postgresql-sink/postgres-sink.sh" --pipeline "$PWD/connect/connect-aws-s3-sink/s3-sink.sh" --no-run
```

```bash
playground repro bootstrap -f "$PWD/connect/connect-debezium-mysql-source/debezium-mysql-source.sh" -d "123456 cdc through ksqldb" --pipeline "$PWD/connect/connect-elasticsearch-sink/elasticsearch-sink.sh" --pipeline-step ksqldb --no-run
```

```bash
playground repro bootstrap -f "$PWD/connect/connect-debezium-mysql-source/debezium-mysql-source.sh" -d "123456 cdc through flink" --pipeline "$PWD/connect/connect-jdbc-postgresql-sink/postgres-sink.sh" --pipeline-step flink --no-run
```

```bash
playground repro bootstrap -f "$PWD/ccloud/fm-datagen-source/fully-managed-datagen-source.sh" -d "123456 datagen to s3" --pipeline "$PWD/ccloud/fm-aws-s3-sink/fully-managed-s3-sink.sh" --no-run
```


