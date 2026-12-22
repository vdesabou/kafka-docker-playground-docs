# playground connector

🔗 Connector commands

Everything you would otherwise do with curl on the Connect REST API, with  
the right host, port and credentials already figured out. Most commands  
work whether the connector is self managed in the connect container or  
fully managed in Confluent Cloud: the "☁️ Fully managed" line of the help  
of each command says whether it does.

**🔍 Look at what is running**

- **diagnose**: status, errors, lag or offsets, next steps
- **status**: is it RUNNING, and if not, the stack trace
- **wait**: wait until it is RUNNING (or another state)
- **tasks**: state, worker, config, partitions of each task
- **history**: states, failures, restarts, config changes
- **metrics**: throughput, time and errors per task
- **show-lag**: consumer lag of a sink (`--once`: a snapshot)
- **offsets get**: where the connector is reading or writing
- **topics**: the topics a connector is using
- **show-config**: the configuration actually applied
- **effective-config**: the producer / consumer / admin configs the tasks really use, and where each value comes from
- **diff**: config vs a file, a connector or the defaults
- **reconcile**: did every record reach the table? lost, duplicated, different rows
- **logs**: connect logs, or the fully managed logs
- **error-recommendations**: fixes for a failed fully managed connector
- **display-metrics-api**: Telemetry API metrics (fully managed)
- **display-metrics-api-with-grafana**: the same, plotted in Grafana
- **display-leader-name**: the leader of the connect workers
- **open-ccloud-connector-in-browser**: its page in the Confluent Cloud console
- **benchmark**: records per second, vs the previous run
- **smt test**: what a transform chain does to a record

**🛠️ Change it**

- **create-or-update**: create it, or apply a new config, from stdin
- **validate**: check a config with the plugin, create nothing
- **lint**: best-practice warnings on a config
- **upgrade-check**: what changes for a config with a newer plugin
- **convert**: a customer config (CFK, terraform...) to another format
- **update**: edit the running config in your editor
- **pause / resume / stop / restart / delete**
- **offsets alter / reset**: rewind or fast-forward a connector
- **offsets get-offsets-request-status**: did the last fully managed change apply

**🧑‍🔬 Understand it**

- **show-config-parameters**: every parameter the plugin accepts
- **select-config**: pick parameters interactively
- **snippets**: converter (or data format) and dlq config
- **plugins**: plugins installed (`--all`: transforms...)
- **versions**: installed version vs latest on Confluent Hub
- **sourcecode**: the source on GitHub, grep it, diff versions
- **open-docs**: open the Confluent documentation

**🐞 Dig deeper**

- **log-level**: raise connect log level for this connector
- **enable-remote-debugging / disable-remote-debugging**: attach a java debugger to the connector code
- **oracle-cdc-xstream**: Oracle XStream queries and diagnostics report

**🚚 Move it to Confluent Cloud**

- **translate**: self managed config to fully managed config
- **connect-migration-utility**: discovery, then migrate with the offsets

Without `--connector`, commands apply to every connector of the example,  
which is usually what you want since most examples run only one.

🤖 For scripts and AI agents: status, wait, diagnose, validate, tasks,  
topics, history, metrics, show-lag, offsets get, diff and smt test take  
`--json` (only the JSON on stdout, the log lines on stderr), and status  
and diagnose take `--fail-on-error` for an exit code.

## Usage

```bash
playground connector COMMAND
```

## Commands

- [benchmark](playground%20connector%20benchmark) - 🏎️ Benchmark the throughput of a connector
- [connect-migration-utility](playground%20connector%20connect-migration-utility) - 🧩 Run Kafka Connector Migration Utility (see https://github.com/confluentinc/connect-migration-utility/) on running connect cluster
  - [discovery](playground%20connector%20connect-migration-utility%20discovery) - 👨‍🔬 Discover connectors in the local connect cluster and export their configurations to files
  - [migrate](playground%20connector%20connect-migration-utility%20migrate) - 🪄 Migrate discovered connectors to fully managed connectors
- [convert](playground%20connector%20convert) - 🔄 Convert a connector config from the format a customer sent to another one
- [create-or-update](playground%20connector%20create-or-update) - 🧑‍🎨 Create or update connector
- [delete](playground%20connector%20delete) - 🗑️ Delete connector
- [diagnose](playground%20connector%20diagnose) - 🩺 Diagnose a connector in one call: status, errors and progress
- [diff](playground%20connector%20diff) - 🔀 Diff the config of a running connector with another config
- [disable-remote-debugging](playground%20connector%20disable-remote-debugging) - 🛑 Disable java remote debugging for the connector.
- [display-leader-name](playground%20connector%20display-leader-name) - 👑 Display Connect Worker leader name using JMX MBean leader-name from kafka.connect:type=connect-worker-rebalance-metrics
- [display-metrics-api](playground%20connector%20display-metrics-api) - 〽️ Display metrics api for fully managed connector
- [display-metrics-api-with-grafana](playground%20connector%20display-metrics-api-with-grafana) - 📊 Display metrics api for fully managed connector in Grafana dashboard
- [effective-config](playground%20connector%20effective-config) - 🎛️ The client configs the connector's tasks really use, and where each value comes from
- [enable-remote-debugging](playground%20connector%20enable-remote-debugging) - ✨ Enable java remote debugging for the connector.
- [error-recommendations](playground%20connector%20error-recommendations) - 💡 Show error recommendations for fully managed connectors
- [flow](playground%20connector%20flow) - 🗺️ Show the flow of the running connectors: source → topic → sinks, with the records, the lag and the DLQ
- [history](playground%20connector%20history) - 🕰️ Show the history of a connector: state changes, failures, restarts and config changes
- [lint](playground%20connector%20lint) - 🧪 Best-practice warnings on a connector config (no environment needed)
- [log-level](playground%20connector%20log-level) - 🧬 Set connect log level
- [logs](playground%20connector%20logs) - 🕵️ Tail and follow connect logs
- [metrics](playground%20connector%20metrics) - 📈 Show the metrics of a connector: throughput, time, errors, and the metrics of the connector itself
- [offsets](playground%20connector%20offsets) - 💈 Handle source and sink connectors offsets
  - [alter](playground%20connector%20offsets%20alter) - ⛏️ Alter offsets for source and sink connectors
  - [get](playground%20connector%20offsets%20get) - 🏹 Get current offsets for source and sink connectors
  - [get-offsets-request-status](playground%20connector%20offsets%20get-offsets-request-status) - 👁️‍🗨️ Get the status of the previous offset request
  - [reset](playground%20connector%20offsets%20reset) - 🆕 Reset offsets for source and sink connectors
- [open-ccloud-connector-in-browser](playground%20connector%20open-ccloud-connector-in-browser) - 🤖 Open Fully Managed connector in browser (Confluent Cloud dashboard)
- [open-docs](playground%20connector%20open-docs) - 🧑‍🎓 Open connector documentation of currently running connector(s)
- [oracle-cdc-xstream](playground%20connector%20oracle-cdc-xstream) - 🅾️ Specific Oracle CDC Xstream commands
  - [debug](playground%20connector%20oracle-cdc-xstream%20debug) - 🐞 Execute various SQL commands to debug xstream components
  - [generate-report](playground%20connector%20oracle-cdc-xstream%20generate-report) - ⚙️ Generate and open oracle cdc xstream connector diagnostics
- [pause](playground%20connector%20pause) - ⏸️ Pause connector
- [plugins](playground%20connector%20plugins) - 🎨 Show all connector plugins installed. You can also display transforms, converters and predicates using `--all` flag
- [reconcile](playground%20connector%20reconcile) - 🧮 Compare the records of the topic with the rows of the table: lost, duplicated, different?
- [restart](playground%20connector%20restart) - ♻️ Restart connector
- [resume](playground%20connector%20resume) - ⏯️ Resume connector
- [select-config](playground%20connector%20select-config) - 🗜️ Easily select config from all possible configuration parameters of connector
- [set-plugin-version](playground%20connector%20set-plugin-version) - 🔢 Run a connector on another version of its plugin installed on the worker (connector.plugin.version, KIP-891, CP 8.1+)
- [show-config](playground%20connector%20show-config) - 🧰 Show current connector config that was applied
- [show-config-parameters](playground%20connector%20show-config-parameters) - 🔩 Show all possible configuration parameters of connector
- [show-lag](playground%20connector%20show-lag) - 🐢 Show lag of sink connector
- [smt](playground%20connector%20smt) - 🧪 Single message transforms (SMT)
  - [test](playground%20connector%20smt%20test) - 🧪 Apply the transform chain (SMT) of a connector to a record, step by step
- [snippets](playground%20connector%20snippets) - 🔌 useful snippets
- [sourcecode](playground%20connector%20sourcecode) - 🧑‍💻 open source code url for connector(s) used in example
- [status](playground%20connector%20status) - 🧩 Show status of all connectors
- [stop](playground%20connector%20stop) - 🛑 Stop connector (only available since CP 7.5)
- [tasks](playground%20connector%20tasks) - 🧵 Show the tasks of a connector: state, worker, config and partitions
- [topics](playground%20connector%20topics) - 📚 Show the topics a connector is using, or reset that list
- [translate](playground%20connector%20translate) - 💱 Translate Self Managed Connector Plugin Configurations to Fully Managed Connector Plugin Configuration
- [update](playground%20connector%20update) - 🛠️ Update connector configuration by opening current connector config in text editor set with playground config editor `<editor>` (default is code). Once file is saved, the new configuration is updated.
- [upgrade-check](playground%20connector%20upgrade-check) - 🔼 What changes for this connector config when the plugin is upgraded (no environment needed)
- [validate](playground%20connector%20validate) - ✅ Validate a connector config without creating the connector
- [versions](playground%20connector%20versions) - 🧞 Get current and latest versions available on Confluent Hub for connector(s) used in example
- [wait](playground%20connector%20wait) - ⏳ Wait for connectors to reach a state
- [worker-health](playground%20connector%20worker-health) - 🩺 Health of the Connect workers (GET /health, KIP-1017)

## Examples

```bash
playground connector diagnose
```

```bash
playground connector status
```

```bash
playground connector status --json
```

```bash
playground connector resume --connector <connector-name>
```

```bash
playground connector pause -c <connector-name>
```

```bash
playground connector delete -c <connector-name>
```


