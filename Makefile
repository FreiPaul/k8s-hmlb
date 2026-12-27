SCHEMATIC=7d4c31cbd96db9f90c874990697c523482b2bae27fb4631d5583dcd9c281b1ff
TALOS_VERSION=v1.15.0
COMMON_OPTS = \
	talosctl gen config k8s-hmlb https://192.168.178.10:6443 \
	--with-secrets ~/talos-lab/secrets.yaml \
	--config-patch @patches/all.yaml \
	--config-patch @$(HOME)/talos-lab/tailscale.yaml \
	--install-disk /dev/sda \
	--install-image factory.talos.dev/metal-installer-secureboot/$(SCHEMATIC):$(TALOS_VERSION)

.PHONY: gen-cp1 gen-worker1 gen-worker2 gen-storage1 validate-cp1 validate-worker1 validate-worker2 validate-storage1

gen-cp1:
	$(COMMON_OPTS) \
	--config-patch-control-plane @patches/cp1.yaml \
	--output ~/talos-lab/cp1 --force
validate-cp1: gen-cp1
	talosctl validate --mode metal --config ~/talos-lab/cp1/controlplane.yaml
gen-worker1:
	$(COMMON_OPTS) \
	--config-patch-worker @patches/worker1.yaml \
	--output-types worker \
	--output ~/talos-lab/worker1.yaml --force
validate-worker1: gen-worker1
	talosctl validate --mode metal --config ~/talos-lab/worker1.yaml
gen-worker2:
	$(COMMON_OPTS) \
	--config-patch-worker @patches/worker2.yaml \
	--output-types worker \
	--output ~/talos-lab/worker2.yaml --force
validate-worker2: gen-worker2
	talosctl validate --mode metal --config ~/talos-lab/worker2.yaml
gen-storage1:
	$(COMMON_OPTS) \
	--config-patch-worker @patches/storage1.yaml \
	--output-types worker \
	--output ~/talos-lab/storage1.yaml --force
validate-storage1: gen-storage1
	talosctl validate --mode metal --config ~/talos-lab/storage1.yaml
