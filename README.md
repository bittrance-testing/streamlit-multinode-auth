# Streamlit Google Auth demo app

## Installation

Register an app client through Google Cloud console and update `secrets.yaml` with client id and secret.

```shell
kind create cluster
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/main/deploy/static/provider/kind/deploy.yaml
docker build -t bittrance/streamlit-multinode-auth:latest .
kind load docker-image bittrance/streamlit-multinode-auth:latest
kubectl apply -f ./deployment.yaml
```

Direct a browser to http://streamlit-mulitnode-auth.localtest.me.

To scale the app down to one replica:

```shell
kubectl --namespace streamlit-multinode-auth scale deployment streamlit-multinode-auth --replicas 1
```
