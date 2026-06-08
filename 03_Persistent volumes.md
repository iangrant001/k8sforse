# Persistent volumes and how to create.

### Storage is ephemral - is not persistent will be lost on reboot.

In Kubernete's the storage is **decoupled** from the compute.  The container is started then the read only image is copied to a host to run the workload. Inside that directory an enviroment is created to store files that the container can modify.

To create persistent storage it must be **separate** from the container. Eg, network storage or clould storage not directy attached.

Two ways storage can be used:

**Pod Volumes** - storage inside the container<br/>
**Persistent Volume** -  some external storage we can access.<br/>
**Persistent Volume Claim**  - Specifies *what is needed*, not* how it’s provided.*<br/>

===

We have 3 YAML file to help us create an example to see how storage works

Lets begin by seeing what we can attach to our pods by checking the spec.

```bash,nocopy,line-numbers,wrap
kubectl explain pod.spec.volumes | less
kubectl explain storageclass
```
Here is a simple example - the first script creates the persistent volume.
```bash,nocopy,line-numbers,wrap
kubectl create -f pv.yaml
kubectl describe pv pv-volume
```

Our next script creates the claim - a PVC the developer asks for space and if its read only or read\write - not where its located, can be *any* this namespace has access to.

```bash,nocopy,line-numbers,wrap
kubectl create -f pvc.yaml
kubectl get pv,pvc
```
We can now use that storage with ngnix server deployment - lets add webpage, and test it, we have an index.html file in the home dir.

```bash,nocopy,line-numbers,wrap
kubectl apply -f pv-pod.yaml
kubectl get pv,pvc
# see our pod has claimed the storage it shows as bound.
kubectl get pods
# copy the name of our pod and place it in the string below
kubectl cp index.html <pv-pod-xxxxx>:/usr/share/nginx/html/index.html
# lets review the yaml for service to expose our page.
vi nginx.yaml
kubectl apply -f nginx.yaml
kubectl get svc
```

