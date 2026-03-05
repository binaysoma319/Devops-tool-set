#!/bin/bash

echo "Getting AKS credentials..."

az aks get-credentials \
  --resource-group rg-aks \
  --name aks-cluster

echo "Deploying application..."

kubectl apply -f deployment.yaml

echo "Checking pods..."

kubectl get pods
