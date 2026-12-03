# playground broker

🖥️ Broker commands

- **config**: read and change dynamic broker configs
- **scram**: SCRAM credentials of the users
- **delegation-token**: create, describe, renew and expire delegation tokens
- **feature**: feature levels: get, upgrade, downgrade (kafka-features)
- **health**: brokers down, partition problems, KRaft quorum
- **stop / start**: stop (or kill) a broker, start it again
- **rolling-restart**: restart the brokers one by one, safely
- **transactions**: list transactions, find and abort hanging ones
- **balancer**: status of Self-Balancing
- **remove**: remove a broker: Self-Balancing drains it
- **describe**: brokers, KRaft quorum, feature levels, API versions
- **metrics**: key JMX metrics of each broker

Not available on Confluent Cloud. In mdc-\* environments, pick the cluster  
with `--cluster` us|europe.

🍪 Deep dive: https://kafka-docker-playground.io/#/deep-dive-broker

## Usage

```bash
playground broker COMMAND
```

## Kafka commands

- [balancer](playground%20broker%20balancer) - ⚖️ Self-Balancing Clusters commands
  - [status](playground%20broker%20balancer%20status) - ⚖️ Status of the balancer
- [config](playground%20broker%20config) - ⚙️ Dynamic broker config commands
  - [delete](playground%20broker%20config%20delete) - 🗑️ Remove a dynamic broker config
  - [get](playground%20broker%20config%20get) - 🔎 Display dynamic broker configs
  - [set](playground%20broker%20config%20set) - ⚙️ Set a dynamic broker config
- [delegation-token](playground%20broker%20delegation-token) - 🎟️ Delegation tokens
  - [create](playground%20broker%20delegation-token%20create) - 🆕 Create a delegation token
  - [describe](playground%20broker%20delegation-token%20describe) - 🔎 Describe the delegation tokens
  - [expire](playground%20broker%20delegation-token%20expire) - ⌛ Expire a delegation token
  - [renew](playground%20broker%20delegation-token%20renew) - 🔁 Renew a delegation token
- [describe](playground%20broker%20describe) - 🗺️ Describe the cluster
- [feature](playground%20broker%20feature) - 🏷️ Feature levels of the cluster
  - [downgrade](playground%20broker%20feature%20downgrade) - ⬇️ Finalize a lower level of a feature (kafka-features downgrade)
  - [get](playground%20broker%20feature%20get) - 🔎 Finalized and supported levels of the features
  - [upgrade](playground%20broker%20feature%20upgrade) - ⬆️ Finalize a higher level of a feature (kafka-features upgrade)
- [health](playground%20broker%20health) - 🩺 Check the health of the cluster
- [metrics](playground%20broker%20metrics) - 📈 Display the key JMX metrics of the brokers
- [remove](playground%20broker%20remove) - 🧹 Remove a broker with Self-Balancing
- [rolling-restart](playground%20broker%20rolling-restart) - 🔄 Restart the brokers one by one, like a rolling upgrade
- [scram](playground%20broker%20scram) - 🧂 SCRAM credentials of the users
  - [delete](playground%20broker%20scram%20delete) - 🗑️ Remove the SCRAM credential of a user for a mechanism
  - [list](playground%20broker%20scram%20list) - 📋 List the users and their SCRAM mechanisms
  - [set](playground%20broker%20scram%20set) - 🔑 Add or replace the SCRAM credential of a user for a mechanism
- [start](playground%20broker%20start) - ▶️ Start a broker stopped with `playground broker stop`
- [stop](playground%20broker%20stop) - 🛑 Stop a broker
- [transactions](playground%20broker%20transactions) - 💱 Transaction commands
  - [abort](playground%20broker%20transactions%20abort) - 🧹 Abort a hanging transaction
  - [describe](playground%20broker%20transactions%20describe) - 🔎 Describe a transactional id
  - [describe-producers](playground%20broker%20transactions%20describe-producers) - 🏭 Describe the active producers of a topic
  - [find-hanging](playground%20broker%20transactions%20find-hanging) - 🧟 Find hanging transactions
  - [force-terminate](playground%20broker%20transactions%20force-terminate) - 💣 Force abort the ongoing transaction of a transactional id
  - [list](playground%20broker%20transactions%20list) - 📋 List the transactional ids


