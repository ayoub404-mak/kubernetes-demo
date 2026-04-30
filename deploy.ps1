# #!/bin/bash
# set -e

# NAME="kubernetes-demo-api"
# USERNAME="ayoubami404"
# IMAGE="$USERNAME/$NAME:latest"

# KUBECTL="C:\Users\hp\Documents\project\devops\kubernetes-demo\kubectl.exe"

# echo "Building Docker image..."
# docker build -t $IMAGE .

# echo "Pushing image to Docker hub..."
# docker push $IMAGE

# echo "Applying kubernetes manifests..."
# kubectl apply -f k8s/deployment.yaml 
# kubectl apply -f k8s/service.yaml 

# echo "Getting pods..."
# kubectl get pods

# echo "Getting services..."
# kubectl get services

# echo "Fetching the main services"
# kubectl get services $NAME-service

#----------------------------------powershell version 
# deploy.ps1
$ErrorActionPreference = "Stop"

$NAME = "kubernetes-demo-api"
$USERNAME = "ayoubami404"
$IMAGE = "$USERNAME/$NAME`:latest"

Write-Host "Building Docker image..." -ForegroundColor Green
docker build -t $IMAGE .

Write-Host "Pushing image to Docker hub..." -ForegroundColor Green
docker push $IMAGE

Write-Host "Applying kubernetes manifests..." -ForegroundColor Green
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml

Write-Host "`nGetting pods..." -ForegroundColor Green
kubectl get pods

Write-Host "`nGetting services..." -ForegroundColor Green
kubectl get services

Write-Host "`nFetching the main services" -ForegroundColor Green
kubectl get services "$NAME-service"