# Quotas

Our cluster are dynamic and we can scale them up and down as needed. In modern IT infrastructure its good to set constraints around the usuage. In Kubernetes we can use a ResourceQuota.

```bash,nocopy,line-numbers,wrap
kubectl apply -f dev-quota.yaml

# Show the quota and current usage
kubectl describe resourcequota dev-quota -n dev
```
Now we've set the quota we need to add some limits to our deployment.
```bash,nocopy,line-numbers,wrap
vi superapp1.yaml
# new manifest contains limits to apply to our superapp.
kubectl apply -f superapp1.yaml

```
Now lets see if we can test the quota by exceeding the limits
```bash,nocopy,line-numbers,wrap
kubectl scale deployment superapp --replicas=6 -n dev
# to see what happened lets look at the replica set.
kubectl describe replicaset -n dev
# Usage can be monitored with this command
kubectl describe resourcequota dev-quota -n dev
```
