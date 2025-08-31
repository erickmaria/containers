# Kind Management

### Kind Setup

#### create cluster
```
make cluster-create
```

#### envcontainer
After create cluster, run the folowing command in host to envcontaner access cluster via kubectl 
```
docker network connect kind containers-kubernetes
```

### Workloads

Install with helmfile
```
helm plugin install https://github.com/databus23/helm-diff
make helmfile
```

<!-- https://github.com/kedacore/keda -->
<!-- https://github.com/rancher/rancher -->
<!-- https://github.com/cert-manager/cert-manager -->

### Others Workflows: https://github.com/collabnix/kubetools?tab=readme-ov-file#table-of-contents
- https://github.com/kubernetes/autoscaler/tree/master/vertical-pod-autoscaler
  - https://github.com/FairwindsOps/goldilocks
- https://github.com/rancher/fleet
- https://github.com/kubernetes-sigs/descheduler
- https://github.com/che-incubator/kubernetes-image-puller
- https://github.com/robusta-dev/holmesgpt
- https://github.com/stakater/Reloader
https://github.com/philippemerle/KubeDiagrams

### Utils
Por fowards
```
kubectl port-forward -n kube-system svc/hubble-ui 8000:80
kubectl port-forward -n argo-workflows svc/argo-workflows-server 8001:2746
```

### FAQ

- [Pod errors due to “too many open files](https://kind.sigs.k8s.io/docs/user/known-issues/#pod-errors-due-to-too-many-open-files)