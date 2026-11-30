# playground broker delegation-token

🎟️ Delegation tokens

Create, describe, renew and expire delegation tokens (wraps  
kafka-delegation-tokens). A delegation token is a shared secret  
between the brokers and a client: the client logs in with SASL/SCRAM,  
with the token id as username, the HMAC as password and  
tokenauth="true" in its JAAS config.

- **create**: a token for the principal of the CLI, with its renewers
- **describe**: the tokens, their expiry and max dates
- **renew**: push the expiry date of a token
- **expire**: expire a token (-1: invalidated right away)

The brokers need delegation.token.master.key (the same on every broker)  
and a SASL listener with SCRAM. Token requests must come from a SASL or  
SSL authenticated client, not from a client that logged in with a token.

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/other/delegation-tokens

## Usage

```bash
playground broker delegation-token COMMAND
```

## Kafka commands

- [create](playground%20broker%20delegation-token%20create) - 🆕 Create a delegation token
- [describe](playground%20broker%20delegation-token%20describe) - 🔎 Describe the delegation tokens
- [expire](playground%20broker%20delegation-token%20expire) - ⌛ Expire a delegation token
- [renew](playground%20broker%20delegation-token%20renew) - 🔁 Renew a delegation token


