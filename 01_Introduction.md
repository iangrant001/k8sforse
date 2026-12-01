
👋 Introduction
===============

## Welcome to Kubernetes for SE's

> [!IMPORTANT]
> All of these labs use **vi** to edit the files, **REMEMBER** <br/>
> press i to edit <br/>
> escape  to leave editing mode <br/>
> then **:wq** to write the file save and quit <br/>
> <br/>
> Anything beginning with a **hash symbol #** is a comment

We are going to do some of the kubernetes basics
``kubectl`` is the main control command, we can interogate our cluster with **get**, **describe** and **explain** switches.
Run each of these commands one at a time.
```bash,nocopy,line-numbers
# this command shows all the nodes in the cluster
kubectl get nodes
kubectl get pods
# nothing there as we are yet to create anythihg
kubectl get pods -A
# this is showing us all the parts of the cluster - we don't see these as the are in a different namespace.
# Explain can be very useful to figure out what settings you need for your pods
kubectl explain pods
kubectl explain pods.spec | more
# press q to get out of more
kubectl explain deployment
```
### Lets deploy a simple webserver
```bash,nocopy,line-numbers
kubectl create deployment myapp --image nginx

kubectl get pods
kubectl get pods -o wide
kubectl describe deploy myapp
# We only have one node lets add some more
kubectl scale deploy myapp --replicas=3
```
### what command should I run to see how many pods are now running?


🏁 Finish
=========

To complete this challenge, press **Check**.
