# azure / 05 — App Service (PaaS)

Deploys an **App Service** web app on the **F1 Free** plan. This is the **PaaS**
counterpart to the VM example: Azure runs and patches the platform, you would
just push code.

## What it creates

- Resource group
- App Service Plan (`F1` Free by default)
- Linux Web App at `https://app-tfdemo-<random>.azurewebsites.net`

## Run it

```bash
az login
export ARM_SUBSCRIPTION_ID="<your-subscription-id>"

terraform init
terraform apply
# open the app_url output (it serves Azure's default page until you deploy code)
```

Try the paid Basic tier (enables custom containers / always-on):

```bash
terraform apply -var="sku_name=B1"
```

## Clean up

```bash
terraform destroy
```

## AZ-900 note — IaaS vs PaaS

| | [`03-linux-vm`](../03-linux-vm/) (IaaS) | This example (PaaS) |
|---|---|---|
| OS patching | you | Azure |
| Runtime/web server | you install nginx | Azure provides it |
| Scaling | you build it | change the plan SKU |
| You provide | everything | just the app code |

Fewer knobs, less responsibility — that's the PaaS trade-off the exam highlights.
