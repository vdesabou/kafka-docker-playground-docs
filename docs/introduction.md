<h1 class="home-title"><span class="home-logo">🐳</span><span class="home-name">kafka<i>-</i>docker<i>-</i><em>playground</em></span></h1>

<div class="home-hero">
<p class="home-hero-title">Reproduce any Kafka issue <span>in minutes</span></p>
<p class="home-hero-subtitle">Ready-to-run Apache Kafka® and Confluent examples, at any version, and a CLI that tells you what is wrong.</p>
<div class="home-buttons">
<a class="home-button primary" href="#/how-to-use?id=%e2%9a%a1-install-in-one-command">⚡ Install in one command</a>
<a class="home-button" href="#/examples">👾 Find an example</a>
<a class="home-button" href="#/which-command">🧭 Which command do I need?</a>
<a class="home-button" href="#/how-to-use?id=%f0%9f%8c%90-in-your-browser-github-codespaces">🌐 Try in your browser</a>
</div>
<div class="home-player">
<div class="home-player-bar"><span class="home-player-tabs">
<button type="button" data-src="videos/find-example.mp4" data-caption="Find the example closest to your case, then run it with the Confluent Platform and connector versions you need." class="active">🔎 Find</button>
<button type="button" data-src="videos/diagnose.mp4" data-caption="A connector stopped working: status, error digest with the root cause, progress and next steps, in one command.">🩺 Diagnose</button>
<button type="button" data-src="videos/logs.mp4" data-caption="Turn on DEBUG for a connector, then wait for the log line you are looking for.">📜 Logs</button>
<button type="button" data-src="videos/analyze.mp4" data-caption="Digest thread dumps, GC logs, heap dumps, flight recordings, CFK bundles or Oracle XStream reports.">🔬 Analyze</button>
<button type="button" data-src="videos/validate-diff.mp4" data-caption="A customer sent their config: validate it without creating anything, then diff it with the example.">✅ Validate</button>
<button type="button" data-src="videos/repro-bootstrap.mp4" data-caption="Turn an example into a reproduction model of your own issue, ready to edit and run.">👷 Repro</button>
<button type="button" data-src="videos/repro-pipeline.mp4" data-caption="Chain a source example and sink examples in a single reproduction model.">🔗 Pipeline</button>
<button type="button" data-src="videos/claude-code.mp4" data-caption="Ask in plain language: Claude Code checks the connector with the playground CLI and explains the root cause and the fix.">🤖 Claude</button>
</span></div>
<video src="videos/find-example.mp4" autoplay muted playsinline></video>
<p class="home-player-caption">Find the example closest to your case, then run it with the Confluent Platform and connector versions you need.</p>
</div>
<div class="home-numbers">
<a href="#/content?id=🔗-connectors"><b>170+</b><span>self-managed connectors</span></a>
<a href="#/content?id=🤖-fully-managed-connectors"><b>110+</b><span>fully managed connectors</span></a>
<a href="#/examples" title="ksqlDB, Flink, Schema Registry, REST Proxy, clients, multi-data-center, brokers, security"><b>90+</b><span>other examples</span></a>
<a href="#/content?id=🔐-environments"><b>15+</b><span>secured environments</span></a>
<a href="#/which-command"><b>300</b><span>CLI commands to troubleshoot</span></a>
</div>
</div>

## 🏁 Getting started

```bash
# 1. install the playground (macOS, Linux, WSL)
curl -fsSL https://kafka-docker-playground.io/install.sh | bash

# 2. find the example closest to your case
playground find-example "s3 sink"

# 3. run it, with the Confluent Platform version you need
playground run -f connect/connect-aws-s3-sink/s3-sink.sh --tag 8.4.1
```

Prefer menus? `playground run` alone lets you pick the example and its options. All the ways to run (Codespaces, EC2, Podman) and the prerequisites are in **[🚀 How to Use](/how-to-use.md)**; every example, with its README and CI status, is in the **[👾 Examples](/examples.md)** page.

☁️ Fully managed connectors on Confluent Cloud? Set up **[your own clusters, and a nightly cleanup](/how-to-use?id=🏗️-recommended-your-own-clusters-and-a-nightly-cleanup)** once (`playground account ccloud setup`, `playground cloud-resources nightly-cleanup enable`): no cluster to create on each run, nothing left billed overnight.

🎬 Want the explanation too? The **[Bite size sessions](/sessions.md)** are 2–3 minute narrated walkthroughs of one command, from the symptom to the HTML report.

## ✨ What you can do

### ▶️ Run

- 🔗 177 self-managed [connector examples](/content?id=🔗-connectors) and 112 [fully managed ones](/content?id=🤖-fully-managed-connectors), plus [Confluent Cloud](/content?id=☁️-confluent-cloud), [commercial features](/content?id=💸-confluent-commercial) (Tiered Storage, Control Center, audit logs…), [Cluster Linking, Replicator and MirrorMaker 2](/content?id=🌍-multi-data-center-deployments) and [other playgrounds](/content?id=👾-other-playgrounds) (ksqlDB, Flink, Schema Registry…)
- 🔐 19 [environments](/content?id=🔐-environments) (SASL, SSL, Kerberos, LDAP, RBAC, OAuth, multi-DC, Ansible), and any self-managed connector example on Kubernetes with `--environment cfk`
- 🎯 Any Confluent Platform or connector [version](/how-to-use?id=🪄-specify-versions), with the third-party accounts of the examples set up and checked for you ([accounts](/how-to-use?id=☁️-accounts-of-the-examples))
- 🌐 Locally with Docker or [Podman](/how-to-use?id=🦭-using-podman-instead-of-docker), in your browser with [GitHub Codespaces](/how-to-use?id=🌐-in-your-browser-github-codespaces), or remotely on [EC2](/playground%20ec2)
- 🗺️ [Start from your area](/areas.md): Connect, brokers and observability, streams and schemas, platform and security

### 🚑 Diagnose

- 🧭 About 300 commands that each answer a support question in one call: [find the right one](/which-command.md) from your own words with `playground find-command`
- 🔌 A connector that fails, is stuck or lags: [connector diagnose](/playground%20connector%20diagnose), [show-lag](/playground%20connector%20show-lag), [flow](/playground%20connector%20flow) (source → topic → sinks), [reconcile](/playground%20connector%20reconcile) (topic vs table)
- 📊 Shareable [reports](/reports.md) for logs, thread and heap dumps, GC logs, flight recordings, network captures, CFK bundles and Oracle XStream reports
- 🐳 [`playground analyze logs` with nothing installed but Docker](/deep-dive-analyze-logs?id=🐳-with-nothing-installed-but-docker), offline: anyone can run it on their own logs, a customer included

### 👷 Reproduce

- 🛠 Turn an example into your own [reproduction model](/toolkit-reproduction-models.md), or chain a source and sinks with the [🔗 pipeline builder](pipeline-builder.html ':ignore')
- 📥 Start from the customer's config as is: [connector create-or-update](/playground%20connector%20create-or-update) reads CFK, Strimzi, terraform and `.properties` files
- 🔀 Find the connector version where a behaviour changed with [repro bisect](/playground%20repro%20bisect), and read the [source code](/playground%20connector-plugin%20sourcecode) or the changelog at the exact version
- 📈 [Benchmark](/toolkit-performance?id=⏱️-benchmark-a-connector) a connector: throughput, version comparison, and where the time of the tasks goes
- 🗄️ Query the databases of the examples with [db sql](/playground%20db%20sql), and check their CDC prerequisites with [db cdc-check](/playground%20db%20cdc-check)

### 🎓 Learn

- 🎬 [Bite size sessions](/sessions.md) (short narrated videos) and 🍪 [deep dives](/deep-dives.md) (mental model, gotchas, a lab replayed nightly by CI, recipes for support repros)
- 🧑‍🎓 [Academy](/academy.md) and 🎓 [how the playground works](/how-it-works.md), CI included
- 🤖 Use it with [Claude Code](/claude-code.md): it picks the right playground commands to find the root cause
- 🎩 On macOS, the kdp [Alfred workflow](/alfred.md) puts examples, plugin versions and running connectors one keystroke away

## 📊 See what it finds

Real reports, generated from the samples shipped in the repository: browse them all in the [reports](/reports) gallery.

<a href="#/reports"><img src="images/reports/thread-dump.png" alt="thread dump report" width="32%"></a>
<a href="#/reports"><img src="images/reports/benchmark.png" alt="connector benchmark report" width="32%"></a>
<a href="#/reports"><img src="images/reports/oracle-xstream-report.png" alt="Oracle XStream report" width="32%"></a>

## 💡 Philosophy

Most examples are deliberately minimal: they let you test components quickly, automatically and with any [version](/how-to-use?id=🪄-specify-versions), and above all [build](/toolkit-reproduction-models.md) your own reproduction models.

## ⭐️ Support my work

Love it? Give it a ⭐️ by clicking below:

<a href="https://github.com/vdesabou/kafka-docker-playground/stargazers"><img src="https://img.shields.io/github/stars/vdesabou/kafka-docker-playground?style=social" style="margin-left:0;box-shadow:none;border-radius:0;height:24px"></a>