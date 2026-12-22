# playground debug oauth

🪪 Check OAuth (SASL/OAUTHBEARER) from a container, step by step: token endpoint, token, broker validation

An OAuth login fails in the JVM with a terse error. This reads how the  
JVM of the container logs in (each sasl.jaas.config with  
OAuthBearerLoginModule of the worker, broker or client properties:  
token endpoint, clientId, clientSecret, scope, login callback handler,  
-Dorg.apache.kafka.sasl.oauthbearer.allowed.urls), asks the token  
endpoint for a token like the Kafka client does (client_credentials),  
then checks the token the way the local broker validates it  
(sasl.oauthbearer.jwks.endpoint.url, expected issuer and audience,  
sub claim name, clock skew), with one ✅ / ❌ line per check and what  
to do:

- **allowed URLs**: the token endpoint (client JVM) and the JWKS (broker JVM) are listed: Kafka 4.0 / CP 8.0 allow no URL by default
- **DNS, TCP, TLS**: the token endpoint and the JWKS answer from the container (and from the broker)
- **token request**: HTTP status, error and error_description of the IdP explained (invalid_client, unauthorized_client, invalid_scope, 404...)
- **token**: a JWT, signed with an asymmetric key
- **JWKS**: the kid of the token is in the JWKS of the broker, RS256/384/512 signature verified
- **expiry, clock**: exp, iat, nbf against the clock of the broker and of the container (its login validates the token too)
- **issuer, audience**: iss and aud against what the broker expects
- **principal**: the claim of sasl.oauthbearer.sub.claim.name: the User: of the ACLs / RBAC bindings

The requests run in a sidecar container (nicolaka/netshoot) that  
shares the network of the container. A container that restarts in a  
loop because its login fails is checked too: its files are read with  
docker cp and the sidecar joins its docker network. The token and the  
client secrets are never printed (claims only). Exits with 1 when a  
check fails.

🧪 Docker only (not cfk).

## Usage

```bash
playground debug oauth [OPTIONS]
```

## Dependencies

#### *python3*

visit https://www.python.org/downloads/ to install

## Options

#### `--verbose, -v`

🐞 Show command being ran.

#### `--container, -c, --pod, -p CONTAINER`

🐳 container name (or pod name when cfk environment is used)

🎓 Tip: you can pass multiple containers by specifying `--container` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Default Value:  | `connect`

#### `--token-endpoint-url TOKEN-ENDPOINT-URL`

🌐 Token endpoint to use (default: sasl.oauthbearer.token.endpoint.url of the container)

#### `--client-id CLIENT-ID`

👤 Client id to use (default: clientId of the JAAS config of the container)

#### `--client-secret CLIENT-SECRET`

🔑 Client secret to use (default: clientSecret of the JAAS config; needed when it comes from a config provider)

#### `--scope SCOPE`

🎯 Scope to ask for (default: scope of the JAAS config or sasl.oauthbearer.scope)

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground debug oauth
```

```bash
playground debug oauth --container broker
```

```bash
playground debug oauth --container connect --client-id connect --client-secret connect-secret
```

```bash
playground debug oauth --json
```


