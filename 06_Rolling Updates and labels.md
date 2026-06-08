# Rolling Updates and labels

Kubernetes can update the application version on the fly, we can easily update lets see a demo of this process.

```bash,nocopy,line-numbers,wrap
kubectl create deployment rollinginthedeep --image=nginx:1.15
kubectl rollout history deployment
# that shows us all deployments in our namespace. We can narrow it down by naming the deployment.
kubectl rollout history deployment rollinginthedeep
kubectl edit deployment rollinginthedeep # set nginx:latest
kubectl rollout history deployment
kubectl describe deployment rollinginthedeep
kubectl rollout history deployment rollinginthedeep --revision=2
kubecti rollout history deployment rollinginthedeep --revision=1
kubectl rollout undo deployment rollinginthedeep --to-revision=1
```
### Labels
In Kubernetes, a label is a key-value pair attached to a resource (such as a Pod, Deployment, or Service) for labeling purposes. Labels are used to identify and organize resources in various ways.
Key Features:
     Multiple labels: A single resource can have multiple labels.
     Label values: Label values can be any string value, including empty strings.
     Label selectors: Labels can be used as selectors to filter resources.
### Selector
A selector is a mechanism for selecting resources based on their labels.

```bash,nocopy,line-numbers,wrap
kubectl get all --show-labels
kubectl get all --selector app=rollinginthedeep
kubectl label deploy rollinginthedeep owner=adele
kubectl get pods --show-labels
kubectl get all --selector owner=adele
```

