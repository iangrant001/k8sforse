# Ingress
Ingress allows us to create a load balancer infront of our application to allow access.

Ingress is a load balancer working on **Layer7** (Https/Http) which routes services through a single IP. Acting as a reverse proxy.
Examples are:
Traefik
Nginx-ingress

We are going to use nginx-ingress as thats the simplest.

```bash,nocopy,line-numbers,wrap
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.10.1/deploy/static/provider/baremetal/deploy.yaml

# Watch it come up
kubectl get pods -n ingress-nginx
# and verify operations.
kubectl get svc -n ingress-nginx
kubectl edit svc ingress-nginx-controller -n ingress-nginx
# edit the config to set nodePort for http to be : 30088
# check your changes
kubectl get svc -n ingress-nginx
```
Now our loadbalancer is up. lets switch the pv-pod app over to use ingress. Again we will use a yaml file with the changes in.

```bash,nocopy,line-numbers,wrap
vi service1.yaml
kubectl apply -f service1.yaml
```
Now check the tab and you should see our webpage.

Try deleting a pod see how the app stays up.








