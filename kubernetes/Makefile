CLUSTER_NAME=kind

.PHONY: help cluster-create cluster-delete helmfile

help:
	@echo "Usage:"
	@echo "  make cluster-create     - Create a KinD cluster"
	@echo "  make cluster-delete     - Delete the KinD cluster"
	@echo "  make helmfile     			 - Apply workloads"

cluster-create:
	sudo docker network create kind || true
	sudo kind create cluster --name $(CLUSTER_NAME) --config cluster/kind-config.yaml
	sudo kind get kubeconfig --name $(CLUSTER_NAME) --internal --internal > ~/.kube/config

cluster-delete:
	sudo kind delete cluster --name $(CLUSTER_NAME)

helmfile-sync: # sync
	helmfile sync -f workloads/services/helmfile.yaml

helmfile-apply: # apply
	helmfile apply -f workloads/services/helmfile.yaml

services-apply:
	@kubectl apply -f workloads/applications/$(name)

services-delete:
	@kubectl delete -f workloads/applications/$(name)
