# playground broker balancer

⚖️ Self-Balancing Clusters commands

Self-Balancing (confluent.balancer.enable=true on the brokers and the  
controllers) moves replicas when a broker is added (trigger `EMPTY_BROKER`,  
the default) or whenever the load is uneven (`ANY_UNEVEN_LOAD`), and drains a  
broker that `playground broker remove` removes.

- **status**: the status of the balancer, and of the uneven load balancing

🧪 Example: https://github.com/vdesabou/kafka-docker-playground/tree/master/other/self-balancing-clusters

## Usage

```bash
playground broker balancer COMMAND
```

## Kafka commands

- [status](playground%20broker%20balancer%20status) - ⚖️ Status of the balancer


