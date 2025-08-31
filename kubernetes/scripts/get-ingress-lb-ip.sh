#!/bin/sh
kubectl get svc -n nginx-controller nginx-controller-ingress-nginx-controller -o jsonpath='{.status.loadBalancer.ingress[0].ip}'