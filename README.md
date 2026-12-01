# OpenMP Hello World 

A minimal C project that prints a hello-world message from every OpenMP thread with a two stage Dockerfile for building Docker images.

## To build the image

```bash
docker build -t openmp-hello .
```

## To run the container

```bash
docker run --rm openmp-hello
```

With any luck, you will see something like this:

```
Hello from thread 0 of 4
Hello from thread 1 of 4
Hello from thread 2 of 4
Hello from thread 3 of 4
```

## Deploy to Azure Container Registry (ACR)

### Prerequisites

- An Azure account with an active subscription
- The Azure CLI installed (`az --version` to verify). If it isn't available then you can install it with:

  ```bash
  curl -sL https://aka.ms/InstallAzureCLIDeb | sudo bash
  ```

- An existing ACR instance, or create one (see below)

### 1. Log in to Azure

```bash
az login
```

> After running `az login` you might need to authenticate with the URL it prints on the screen.
### 2. Create a resource group and ACR (skip if you already have one)

```bash
az group create --name openmp-rg --location eastus

az acr create \
  --resource-group openmp-rg \
  --name <your-unique-acr-name> \
  --sku Basic
```

> ACR names must be globally unique and lowercase (e.g. `myopenmpacr`).

### 3. Log in to the ACR

```bash
az acr login --name <your-unique-acr-name>
```

### 4. Tag and push the image

Get the full login server name (e.g. `myopenmpacr.azurecr.io`):

```bash
ACR_SERVER=$(az acr show --name <your-unique-acr-name> --query loginServer -o tsv)
```

Tag the local image with the ACR login server:

```bash
docker tag openmp-hello:latest $ACR_SERVER/openmp-hello:latest
```

Push the image:

```bash
docker push $ACR_SERVER/openmp-hello:latest
```

### 5. (Optional) Run the image from ACR

```bash
az acr login --name <your-unique-acr-name>
docker run --rm $ACR_SERVER/openmp-hello:latest
```

## Clean up

Make sure to remove the Azure resources when you no longer need them:

```bash
az group delete --name openmp-rg --yes --no-wait
```
