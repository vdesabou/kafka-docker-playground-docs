# playground account azure

☁️ Set up an Azure subscription for the Azure examples, and check it

- **setup**: a service principal for the examples (unattended runs, CI), resource providers
- **check**: verify the login of the examples (stored service principal, else your az login), its roles, the resource providers

Every Azure example creates its own resource group and deletes it at the  
end: what they need is a login allowed to do it. Without a service  
principal, the examples use your own az login, with no secret stored:  
they reuse its session while it is valid, and open the browser for  
'az login' once it has expired (the tenant may cap it, for example to 12  
hours).

📖 Step by step guide (subscription, roles, what each example needs, troubleshooting):  
https://kafka-docker-playground.io/#/azure

## Usage

```bash
playground account azure COMMAND
```

## Commands

- [check](playground%20account%20azure%20check) - 🩺 Check that the login of the Azure examples works
- [setup](playground%20account%20azure%20setup) - 🛠️ Configure an Azure subscription for the Azure examples


