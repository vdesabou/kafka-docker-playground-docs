# playground broker scram

🧂 SCRAM credentials of the users

List, set and delete the SCRAM credentials (SCRAM-SHA-256,  
SCRAM-SHA-512) the brokers store for each user (wraps kafka-configs  
`--entity-type` users). A SCRAM client logs in only if the user has a  
credential for the mechanism of the client (sasl.mechanism) and the  
listener enables that mechanism (sasl.enabled.mechanisms).

- **list**: the users and the mechanisms they have a credential for
- **set**: add or replace the credential of a user for a mechanism
- **delete**: remove the credential of a user for a mechanism

Works on the sasl-scram environment and any cluster where the brokers  
store SCRAM credentials (not on Confluent Cloud).

## Usage

```bash
playground broker scram COMMAND
```

## Kafka commands

- [delete](playground%20broker%20scram%20delete) - 🗑️ Remove the SCRAM credential of a user for a mechanism
- [list](playground%20broker%20scram%20list) - 📋 List the users and their SCRAM mechanisms
- [set](playground%20broker%20scram%20set) - 🔑 Add or replace the SCRAM credential of a user for a mechanism


