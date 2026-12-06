
# sample-azure

Experiments with Microsoft Azure cloud and HashiCorp Terraform.

## Manage state in Azure Storage


First create a resource group, storage account, and storage container using `az`.
Then let Terraform reference it:

~~~
$ terraform init \
  -backend-config="resource_group_name=tfstate" \
  -backend-config="storage_account_name=tfstate1796589856" \
  -backend-config="container_name=tfstate" \
  -backend-config="key=sample-azure.terraform.tfstate"
~~~

The azurerm provider (4.x) needs the subscription ID from the environment:

~~~
$ export ARM_SUBSCRIPTION_ID=$(az account show --query id -o tsv)
~~~

## Static site

Live at: https://black-glacier-0f1eec10f.8.azurestaticapps.net


Terraform (`static-web-app.tf`) creates the host only.
Upload the web content (`static-web-app/`) with the SWA CLI:

~~~
$ terraform apply
$ ./static-web-app-deploy.sh
~~~
