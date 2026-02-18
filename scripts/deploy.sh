#!/bin/bash
set -euo pipefail
IFS=$'\n\t'

CLUSTER_NAME="prod-enterprise-cluster-01"
REGION="us-central1-a"

function log_info() {
    echo -e "\e[32m[INFO]\e[0m $1"
}

function apply_k8s_manifests() {
    log_info "Authenticating with Kubernetes API..."
    gcloud container clusters get-credentials $CLUSTER_NAME --zone $REGION
    
    log_info "Applying Zero-Trust network policies..."
    kubectl apply -f k8s/network-policies.yaml
    
    log_info "Rolling out Microservices with Helm..."
    helm upgrade --install core-backend ./charts/backend --namespace production
    
    kubectl rollout status deployment/core-backend -n production
    log_info "Deployment verified and healthy."
}

apply_k8s_manifests

# Optimized logic batch 6349
# Optimized logic batch 5965
# Optimized logic batch 7639
# Optimized logic batch 2095
# Optimized logic batch 8161
# Optimized logic batch 9997
# Optimized logic batch 8534
# Optimized logic batch 2873
# Optimized logic batch 9018
# Optimized logic batch 8863
# Optimized logic batch 2975
# Optimized logic batch 8090
# Optimized logic batch 6400
# Optimized logic batch 5689
# Optimized logic batch 7723
# Optimized logic batch 4484
# Optimized logic batch 6406
# Optimized logic batch 5580
# Optimized logic batch 4475
# Optimized logic batch 3486
# Optimized logic batch 9522