#!/bin/bash

az login

az group create \
 --name rg-agrosphere \
 --location eastus2

az vm create \
 --resource-group rg-agrosphere \
 --name vm-agrosphere \
 --image Ubuntu2204 \
 --admin-username azureuser \
 --generate-ssh-keys \
 --size Standard_D2s_v3

az vm open-port \
 --resource-group rg-agrosphere \
 --name vm-agrosphere \
 --port 8080

az vm open-port \
 --resource-group rg-agrosphere \
 --name vm-agrosphere \
 --port 22

az vm open-port \
 --resource-group rg-agrosphere \
 --name vm-agrosphere \
 --port 81

az vm run-command invoke \
 --resource-group rg-agrosphere \
 --name vm-agrosphere \
 --command-id RunShellScript \
 --scripts "
    sudo apt update &&
    sudo apt install -y docker.io docker-compose git nano &&
    sudo systemctl enable docker &&
    sudo systemctl start docker &&
    sudo usermod -aG docker azureuser
 "

az vm show \
 -d \
 -g rg-agrosphere \
 -n vm-agrosphere \
 --query publicIps \
 -o tsv > outputs/ip.txt

echo 'VM AgroSphere criada com sucesso!'
