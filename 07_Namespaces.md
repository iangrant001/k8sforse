# Namespaces

When we deployed the ingress controller in the last challenge, we created a new **namespace**. The namespace concept allows us to isolate different sets of workloads
We can view all the namespaces we have - we have some defaults, one called default which is where we have been working up to now.
```bash,nocopy,line-numbers,wrap
kubectl get namespace
```
Lets create some namespaces here and deploy some apps.

```bash,nocopy,line-numbers,wrap
# Create two namespaces
kubectl create namespace prod
kubectl create namespace dev
```
We can deploy superapp into each.
```bash,nocopy,line-numbers,wrap
# Prod — 3 replicas
kubectl apply -f superapp.yaml -n prod
# Dev — 3 replicas
kubectl apply -f superapp.yaml -n dev
# we can scale back the pods in dev
kubectl scale deploy superapp --replicas=1 -n dev

# Pods are completely separate
kubectl get pods -n prod
kubectl get pods -n dev

#See everything across all namespaces at once
kubectl get pods -A
```