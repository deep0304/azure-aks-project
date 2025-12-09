RESOURCE_GROUP_NAME=tf-rg
LOCATION=eastasia
STORAGE_ACCOUNT_NAME=tfstateaccsave553
CONTAINER_NAME_DEV=tfstate-dev
CONTAINER_NAME_STAGE=tfstate-stage

#Create the resource group
az group create \
    --name $RESOURCE_GROUP_NAME \
    --location $LOCATION

#create the storage account
az storage account create \
    --resource-group $RESOURCE_GROUP_NAME \
    --name $STORAGE_ACCOUNT_NAME \
    --location $LOCATION \
    --sku Standard_LRS \
    --kind StorageV2 \
    --https-only true
az storage account blob-service-properties update \
  --account-name $STORAGE_ACCOUNT_NAME \
  --enable-versioning true \
  --enable-delete-retention true \
  --delete-retention-days 30    

#create the first blob container 
az storage container create \
    --name $CONTAINER_NAME_DEV \
    --account-name $STORAGE_ACCOUNT_NAME \
    --auth-mode login

#creat the second blob container
az storage container create \
    --name $CONTAINER_NAME_STAGE \
    --account-name $STORAGE_ACCOUNT_NAME \
    --auth-mode login