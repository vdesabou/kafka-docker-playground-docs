# playground connector sourcecode

🧑‍💻 open source code url for connector(s) used in example

You can compare different sourcecode versions by specifying `--connector-tag` two times, in such case it will open github in comparison mode

💌 Confluent employees only: for fully managed connectors, use the image version of the fully managed Connect service of the pcc. You must have a Confluent Github token set with `GITHUB_TOKEN` or `GH_TOKEN` environment variable and also be using Confluent VPN.

☁️ Fully managed: supported (Confluent employees, see above); custom connectors: not supported

## Usage

```bash
playground connector sourcecode [OPTIONS]
```

## Options

#### `--only-show-url`

🌐 Only show url

#### `--connector-tag CONNECTOR_TAG`

🔗 Connector version to use

By default, for each connector, the current version is used (for Confluent employees, it will also get latest versions for fully managed connectors)

🎓 Tip: set to " " in order to select the version dynamically (for Confluent plugins, the preview shows the release notes of each version)

🎓 Tip: you can compare different sourcecode versions by specifying `--connector-tag` two times, in such case it will open github in comparison mode

| Attributes      | &nbsp;
|-----------------|-------------
| Repeatable:     |  ✓ Yes

#### `--checkout-only`

📂 Checkout the code at the right tag and print the path of the folder, nothing else

No browser, no editor, no question (with several connectors in the example, the first one is used).  
The path is the last line of the output.

🎓 Tip: use it in scripts and from AI agents, which can then read the code

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--compile`

#### `--grep GREP`

🔎 Grep the code at the version in use (or the `--connector-tag` one): checkout, file:line, 500 lines at most

With 2 `--connector-tag`: only the commits between the two versions whose message matches (case insensitive).  
Extended regular expression, for example "`BATCH_SIZE_DEFAULT`|batch.size"

| Attributes      | &nbsp;
|-----------------|-------------
| Conflicts With: | `--compile`

## Examples

```bash

# will open current version source code for current running connector
# if you're a confluent employee (make sure to set your aws credentials), it will also work on proprietary connectors and fully managed connectors
playground connector sourcecode

# will ask you to select a version
playground connector sourcecode --connector-tag " "

# comparison mode:
playground connector sourcecode --connector-tag "10.2.1" --connector-tag "10.2.0"

# comparison mode (with versions selection):
playground connector sourcecode --connector-tag " " --connector-tag " "

```


