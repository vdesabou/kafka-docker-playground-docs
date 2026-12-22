# playground debug kerberos

🎟️ Check Kerberos from a container, step by step: krb5.conf, KDC, clock, keytab, kinit, service tickets

'debug java-debug `--type` kerberos' gives the traces of the JVM, but  
not a verdict. This reads how the JVM of the container authenticates  
(sasl.jaas.config of the worker or broker properties, the JAAS file of  
-Djava.security.auth.login.config, -Djava.security.krb5.conf,  
sasl.kerberos.service.name, bootstrap.servers and the advertised hosts  
of the local brokers), then runs each step with the MIT Kerberos tools  
and prints one ✅ / ❌ line per check, with what to do:

- **krb5.conf**: realm of the principal, its kdc entries
- **KDC**: the name resolves, TCP 88 answers
- **clock**: skew with the kdc container (or this machine), Kerberos allows 5 minutes
- **keytab**: a key for the principal, kvno, encryption types (no AES)
- **kinit**: a ticket from the KDC with the keytab; the error explained (clock skew, principal not found, key rotated, KDC unreachable...)
- **service tickets**: a ticket for `<service name>`/`<broker host>`@REALM for each broker host (the principal the Kafka client asks for: the host name it connects to, not canonicalized), and its kvno against the keytab of the broker when the broker runs locally (keys rotated on the KDC, old keytab on the broker)
- **reverse DNS**: noted when the broker ip resolves to another name

The checks run in a sidecar container (nicolaka/netshoot, the  
MIT Kerberos tools installed with apk) that shares the network of the  
container, with copies of its keytab and krb5.conf: nothing is  
installed in the container. Exits with 1 when a check fails.

🧪 Docker only (not cfk).

## Usage

```bash
playground debug kerberos [OPTIONS]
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

#### `--principal PRINCIPAL`

👤 Principal to check (default: the one of the JAAS config of the container)

#### `--keytab KEYTAB`

🔑 Keytab to use, path inside the container (default: keyTab of the JAAS config)

#### `--service-name SERVICE-NAME`

🏷️ Service name of the brokers, first part of their principals (default: sasl.kerberos.service.name)

#### `--bootstrap-server BOOTSTRAP-SERVER`

🌐 Broker hosts to get service tickets for, host:port,... (default: bootstrap.servers and the advertised hosts of the local brokers)

#### `--json`

🤖 Print the result as JSON on stdout, and nothing else (the log lines go to stderr)

## Examples

```bash
playground debug kerberos
```

```bash
playground debug kerberos --container broker
```

```bash
playground debug kerberos --container connect --bootstrap-server broker.kerberos-demo.local:9092
```

```bash
playground debug kerberos --principal connect@TEST.CONFLUENT.IO --keytab /var/lib/secret/kafka-connect.key
```

```bash
playground debug kerberos --json
```


