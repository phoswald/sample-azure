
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

## Azure Static Web App

Live at: https://black-glacier-0f1eec10f.8.azurestaticapps.net

Terraform (`tf-static-web-app.tf`) creates the host only.
Upload the web content (`static-web-app/`) with the SWA CLI:

~~~
$ terraform apply
$ ./static-web-app-deploy.sh
~~~

## Azure Container App (nginx)

Live at: https://container-app-nginx.mangograss-15619349.switzerlandnorth.azurecontainerapps.io

Terraform (`tf-container-app-nginx.tf`) runs the nginx image from `container-app-nginx/`
on Azure Container Apps. CI pushes the image with a `YYYYMMDD-hhmm` tag (UTC).

The subscription must be registered for Container Apps once, otherwise the apply fails
with `MissingSubscriptionRegistration`:

~~~
$ az provider register -n Microsoft.App --wait
$ az provider show -n Microsoft.App --query registrationState -o tsv
Registered
~~~

Deploy a specific image tag (the default is set in `tf-container-app-nginx.tf`):

~~~
$ terraform apply -var container_app_nginx_image_tag=YYYYMMDD-hhmm
~~~

## Azure Kubernetes Service (AKS)

Live at: https://sample-azure-aks.swedencentral.cloudapp.azure.com

Terraform (`tf-kubernetes.tf`) creates a one-node cluster (Free tier) in Sweden Central;
the subscription allows no small VM sizes in Switzerland North.
Everything inside the cluster is plain YAML in `kubernetes/`, deployed with `kubectl`:

- `kubernetes/traefik.yaml`: Traefik as ingress controller. Its `LoadBalancer` Service makes Azure
  create a public IP with the DNS name above (annotation `azure-dns-label-name`, must be unique
  within the region). Traefik gets a Let's Encrypt certificate for each Ingress host and
  redirects HTTP to HTTPS.
- `kubernetes/nginx.yaml`: the nginx image from `container-app-nginx/`, with an Ingress for the
  host above. Change the image tag here to deploy a newer build.

~~~
$ terraform apply
$ az aks get-credentials -g my-rg-1 -n my-aks-1
$ kubectl version
$ kubectl get ns
$ kubectl apply -f kubernetes/
$ kubectl get ing,svc,pod,pvc --all-namespaces -o wide
~~~

Traefik requests the certificate as soon as the Ingress exists; that takes a few seconds.
To change the DNS name, edit both the Service annotation in `traefik.yaml` and the Ingress host in `nginx.yaml`.
