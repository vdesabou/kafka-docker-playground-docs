# playground analyze

🔎 Analyze commands

Turn what you collected into findings: each command reads a file (a  
dump, a log, a bundle, a report, yours or one a customer sent) or takes  
it from a running container, and prints a digest with what is wrong and  
what to do, plus (except config) an HTML report to share (opened in your  
browser). They all work offline, and `--sample` runs them on the samples shipped with the  
playground, to see what they report.

- **thread-dump**: deadlocks, lock contention, stuck threads
- **gc-logs**: GC pauses, failures, live set, leak trend
- **heap-dump**: Eclipse MAT leak suspects, retained sizes
- **logs**: ERROR/FATAL digest of logs, folders, zips, CFK support bundles
- **oracle-xstream-report**: Oracle XStream diagnostics (orclcdc_diag)
- **config**: worker, broker, producer, consumer .properties: settings that fail, lose records or are ignored
- **flight-recorder**: JFR: where the time of the connector tasks goes
- **tcp-dump**: network capture: resets, TLS alerts, Kafka errors
- **jscissors**: traced method calls: arguments, durations, exceptions

To collect them: playground debug thread-dump, heap-dump, flight-recorder, tcp-dump, jscissors,  
playground connector oracle-cdc-xstream generate-report,  
playground debug cfk generate-bundle.

## Usage

```bash
playground analyze COMMAND
```

## Commands

- [config](playground%20analyze%20config) - 🧪 Best-practice warnings on Kafka .properties files: Connect worker, broker / KRaft controller, producer, consumer
- [flight-recorder](playground%20analyze%20flight-recorder) - 🛩️ Analyze a Java Flight Recorder recording: where the time of the connector tasks goes
- [gc-logs](playground%20analyze%20gc-logs) - 📈 Analyze JVM Garbage Collection logs
- [heap-dump](playground%20analyze%20heap-dump) - 🔬 Analyze a heap dump with Eclipse Memory Analyzer (MAT), run headless in Docker
- [jscissors](playground%20analyze%20jscissors) - ✂️ Analyze a jscissors trace: what the traced methods did, call by call
- [logs](playground%20analyze%20logs) - 🔥 Show a digest of ERROR/FATAL records found in log files, folders or zip bundles
- [oracle-xstream-report](playground%20analyze%20oracle-xstream-report) - 🅾️ Analyze Oracle XStream CDC diagnostics reports (orclcdc_diag.sql)
- [tcp-dump](playground%20analyze%20tcp-dump) - 🦈 Analyze a network capture (.pcap, .pcapng): refused and reset connections, retransmissions, TLS alerts, DNS errors, Kafka and HTTP errors and response times
- [thread-dump](playground%20analyze%20thread-dump) - 🧵 Analyze java thread dumps: deadlocks, lock contention, stuck and CPU-hungry threads
- [watch](playground%20analyze%20watch) - 👀 Watch a folder (default: ~/Downloads) and analyze every new log file, bundle, dump, capture or report, report opened in the browser


