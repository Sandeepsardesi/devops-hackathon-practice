#!/bin/bash
set -e

# Build local images
docker build -t order:local ./services/order-service
docker build -t payment:local ./services/payment-service

# If using kind:
# kind load docker-image order:local
# kind load docker-image payment:local

kubectl apply -f k8s/namespace.yaml
sed -e 's|ORDER_IMAGE_PLACEHOLDER|order:local|' -e 's|PAYMENT_IMAGE_PLACEHOLDER|payment:local|' k8s/order-deployment.yaml | kubectl apply -f -
sed -e 's|ORDER_IMAGE_PLACEHOLDER|order:local|' -e 's|PAYMENT_IMAGE_PLACEHOLDER|payment:local|' k8s/payment-deployment.yaml | kubectl apply -f -
kubectl apply -f k8s/order-service.yaml
kubectl apply -f k8s/payment-service.yaml
kubectl apply -f k8s/ingress.yaml

kubectl get all -n devops-hack
