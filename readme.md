# k8s-based homelab

This repo maintains the infrastrucure, I run at home as my homelab. It hosts open source services like Nextcloud, Immich and Vaultwarden.


## Features

### Cluster
- 4 Talos Linux nodes (cp1, storage1, worker1, worker2)
- Flux is applying two repos (this and a private one) automatically to the cluster
- intel-gpu-plugin on worker1 for GPU acceleration in services

### Networking
- Flannel as CNI with NetworkPolicies enabled and enforced in each app namespace
- KubeSpan as WireGuard mesh between nodes for encrypted node-to-node communication
- Envoy Gateway as reverse proxy and tailscale-exposed entry point to the services
- MetalLB assigns the gateway its LAN IP
- Tailscale Operator that exposes the gateway to my Tailnet
- cert-manager automatically provides a wildcard certificate for my domain

### Storage and Secrets
- Longhorn provides persistent volumes from central disk on storage1 (single replica)
- Encryption-at-rest via luks2 with keys from dedicated KMS and the TPMs
- SOPS + age, encrypting the secrets in this repo

## Bootstrap
needed:
- Talos secret and Tailscale patch
- SOPS age private key
- Git deploy key for Flux
- KMS server and its keys

1. Generate and validate the talos configs (e.g. `make validate-cp1`)
2. Appyl them to the nodes via talosctl and bootstrap etcd on cp1
3. Install Flux, create `sops-age` and `k8s-hmlb-auth` secrets in `flux-system`
4. Apply the Flux sources; Flux then decrypts and deploys the rest:
   `kubectl apply -f cluster/flux/gitrepository.yaml -f cluster/flux/flux-kustomization.yaml`


## ToDo
- Backup Solution for Persistent Volumes
- Faster SSD-backed storage for databases
- Telemetry and Metrics (and deploy Grafana)
- Setup Renovate