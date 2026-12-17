# playground container set-environment-variables

📦 Set environment variable(s) for a container

The container is recreated with them. The values are remembered: a  
later call (on the same container or another one) keeps them, a  
variable set again replaces its value, and `--restore-original-values`  
gives the container its original definition back without touching the  
others. A new start-environment, `playground stop` and  
`playground container recreate` forget them.

🎓 Tip: you can pass multiple environment variables by specifying `--env` multiple times

Example: `--env` "`KAFKA_OPTS`: -verbose:class" `--env` "`CONNECT_LOG4J_LOGGERS`: org.apache.zookeeper=ERROR,org.I0Itec.zkclient=ERROR,org.reflections=ERROR,org.apache.kafka.connect.runtime.rest.RestServer=ERROR"

## Usage

```bash
playground container set-environment-variables [OPTIONS]
```

## Options

#### `--container, -c, --pod, -p CONTAINER`

🐳 container name (or pod name when cfk environment is used)

🎓 Tip: you can pass multiple containers by specifying `--container` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Default Value:  | `connect`

#### `--env ENV`

📦 Environment variables to set, as "NAME: value" (or "NAME=value")

🎓 Tip: you can pass multiple environment variables by specifying `--env` multiple times

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes
| Conflicts With: | `--restore-original-values`

#### `--restore-original-values`

🧽 Restore back original values before any changes was made

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--env`


