# playground account aws check

🩺 Check the AWS credentials of the AWS examples

Resolves the keys like the examples (environment or secrets store, then  
~/.aws/credentials), tells temporary credentials apart (fully managed  
connectors without a provider integration refuse them), validates them (sts get-caller-identity) and the  
region, then calls each service the examples use (S3, Kinesis, SQS,  
DynamoDB, Lambda and IAM roles, CloudWatch Logs and Metrics, Redshift,  
Athena), checks the bucket name of your examples, and, when  
`AWS_STS_ROLE_ARN` is set, assumes the role like the assume-role variants  
do. Each failure says why and which examples it breaks.

Read-only. Uses your aws CLI, else the amazon/aws-cli image.

With `--example` (what `playground run` does before an AWS example), only  
what that example needs counts: the assume-role setup is checked for the  
assume-role variants only, and temporary credentials are refused only for  
a fully managed example that puts the AWS keys in its connector config.

Exits with 1 when the keys don't work, or when `--example` can't run with them.

## Usage

```bash
playground account aws check [OPTIONS]
```

## Options

#### `--example EXAMPLE`

📄 Check only what this example needs (path of its .sh)

## Examples

```bash
playground account aws check
```

```bash
playground account aws check --example ccloud/fm-aws-s3-sink/fully-managed-s3-sink.sh
```


