# Configmaps

By using ConfigMaps, you can store configuration data outside of your application code and reference it dynamically. This makes it easier to manage complex configurations and reduces the risk of hardcoding sensitive information.

We ar goingto deploy a simple app (even just a MySQL pod) where the database name, user, and host are injected via ConfigMap env vars.

Lets clean up all our test apps
```bash,nocopy,line-numbers,wrap
kubectl delete all --all
````
Review the manifest file if you wish and deploy the app.
```bash,nocopy,line-numbers,wrap
# Deploy everything
kubectl apply -f configmap-demo.yaml

# Show the ConfigMap values clearly
kubectl describe configmap db-config -n dev

# Show the env vars are live inside the pod
kubectl exec -it deployment/webapp -n dev -- env | grep DB_
```

## but you'd never put a real password in a ConfigMap - thats what we have secrets for

We can update this deployment to secure that password with a secret.
```bash,nocopy,line-numbers,wrap
kubectl apply -f update.yaml
 kubectl rollout restart deployment/mysql -n dev
```
Ok so whats changed

```bash,nocopy,line-numbers,wrap
kubectl get secret db-secret -n dev -o jsonpath='{.data.DB_PASSWORD}' | base64 -d
# prints: demopassword
# replace <mysql-pod> with the name of our MySql pod.
kubectl describe pod <mysql-pod> -n dev
# Environment shows: MYSQL_PASSWORD: <set to the key 'DB_PASSWORD' in secret 'db-secret'>
```
