# playground broker transactions force-terminate

💣 Force abort the ongoing transaction of a transactional id

Wraps kafka-transactions force-terminate (KIP-939, requires  
administrative privileges): the coordinator aborts the ongoing  
transaction of `--transactional-id` and bumps its producer epoch, so  
the producer that opened it is fenced (ProducerFencedException on its  
next call). Its records are discarded, and read_committed consumers  
move on.

Unlike abort, it needs the transactional id only, not the partitions  
and start offsets, and it works on a transaction its coordinator  
still tracks (state Ongoing). A hanging transaction, forgotten by its  
coordinator, needs abort (find-hanging).

kafka-transactions force-terminate creates a transactional id it does  
not know: this command checks first that it exists, and exits with 1  
otherwise.

🎓 Tip: KIP-939 is meant for two-phase commit transactions  
(transaction.two.phase.commit.enable=true), which never time out. In  
CP 8.4.1 the Java producer accepts that config but does not send it  
to the coordinator: its transactions still expire after  
transaction.timeout.ms.

## Usage

```bash
playground broker transactions force-terminate [OPTIONS]
```

## Options

#### `--transactional-id, -i TRANSACTIONAL-ID`

🆔 Transactional id (playground broker transactions list `--state` Ongoing)

| Attributes      | &nbsp;
|-----------------|-------------
| Required:       | ✓ Yes

#### `--verbose, -v`

🐞 Show command being ran.

#### `--cluster CLUSTER`

🌍 Cluster to use in an mdc-\* environment (us or europe)

Default: the `PLAYGROUND_CLUSTER` environment variable, else the value set with `playground state set run.cluster <cluster>`. Ignored in the other environments.

| Attributes      | &nbsp;
|-----------------|-------------
| Allowed Values: | `us`, `europe`

## Examples

```bash
playground broker transactions force-terminate --transactional-id payments-txn
```


