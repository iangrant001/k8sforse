# Persistent volumes 2

### Storage is ephemral - is not persistent will be lost on reboot.

In Kubernete's the storage is **decoupled **from the compute.  The container is started then the read only image is copied to a host to run the workload. Inside that directory an enviroment is created to store files that the container can modify.

To create persistent storage it must be **separate** from the container. Eg, network storage or clould storage not directy attached.

We saw in the last class how we can use local storage and thats great for just a single pod.  For a set of replicas we need a more robust way to share the files in our example here we'll use nfs.

===

We have 1 YAML manifest file to help us create an example to see how  shared storage works

Inside we have all the steps to build our nfs share.

Before we run that we need to provision some nfs storage we have a script but it needs making executable first.

```bash,nocopy,line-numbers,wrap
chmod  770 nfs-build.sh
./nfs-build.sh
```
This time we can be a bit more ambious an have all our steps in one yaml file note how the --- are use to divide up the separate tasks, storage, compute and service.
```bash,nocopy,line-numbers,wrap
vi nfs-pod.yaml
kubectl apply -f nfs-pod.yaml
kubectl get pods
```
##  Check our app tab see our page

