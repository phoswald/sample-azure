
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
