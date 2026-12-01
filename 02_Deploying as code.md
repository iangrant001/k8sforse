# Deploying as code.

We can build our kubernetes as code - put all the specifications in a file. Then tell Kubernetes to make it. The file format we use is YAML. These files are called manifests.

Let's create  a yaml file we can build our infrastructure from. Now we have an idea of what we can do lets create a **Super App**.
- run each line **separately** one at a time.
First lets clean up myapp we created in the last step.

```bash,nocopy,line-numbers,wrap
kubectl delete deploy myapp
# The first command will output the yaml code needed to create the deployment of nginx with 3 replicas.
kubectl create deploy superapp --image=nginx --replicas=3 --dry-run=client -o yaml
# Let's run that again but now send it to a file.
kubectl create deploy superapp --image=nginx --replicas=3 --dry-run=client -o yaml >superapp.yaml
vi superapp.yaml
kubectl apply -f superapp.yaml
kubectl get pods
```
Now we can  scale our webserver from 3 replicas to 5 very easily ,  use vi to edit the superapp.yaml file. Then apply the changes.
```bash,nocopy,line-numbers,wrap
vi superapp.yaml
# change Replicas=3 to Replicas=5
kubectl apply -f superapp.yaml
kubectl get pods
```
Kubernetes deployments are self-healing by default lets test that, remember the strategy option in the deployment. Default is a ** rolling update**
```bash,nocopy,line-numbers,wrap
# # replace <superapp-xxx> with one of the pods from the previous command.
kubectl delete pod <superapp-xxx>
kubectl get pods
# note how we have one new pod.
```

## Exposing an app to the internet

Before applying the YAML, let's expose our app manually so you can see how NodePort works.
we could run this command to expose the deployment: `kubectl expose ...`
By default, Kubernetes assigns a random port from the `30000–32767 range `— the same port opens on every node in the cluster, and traffic gets forwarded to your pods automatically.
That works fine for a quick test, but for this lab we want a consistent, predictable port so everyone uses the same URL. That's why we define `nodePort: 30080` explicitly in the YAML — it pins the port rather than letting Kubernetes pick one at random.

First let's have a look at the spec, code and then apply it. We can investigate with what we've created with "get" and "describe"

```bash,nocopy,line-numbers,wrap
#We can see what kind of network services we expose
kubectl explain service.spec | more
vi service.yaml
kubectl apply -f service.yaml
kubectl get svc
kubectl describe svc superapp
```
Open a browser and navigate to http://<IP of your Node>:30001 (this will depend a little on if you are using k8 vanilla or using something like minikube) A bit of AI bashing will get you there. 

🏁 Finish
=========

To complete this challenge, press **Check**.
