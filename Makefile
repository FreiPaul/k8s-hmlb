SCHEMATIC=7d4c31cbd96db9f90c874990697c523482b2bae27fb4631d5583dcd9c281b1ff

.PHONY: gen-config validate

gen-config:
	talosctl gen config k8s-hmlb https://192.168.178.10:6443 \
	--with-secrets ~/talos-lab/secrets.yaml \
	--config-patch @patches/all.yaml \
	--config-patch-control-plane @patches/cp1.yaml \
	--install-disk /dev/sda \
	--install-image factory.talos.dev/metal-installer-secureboot/$(SCHEMATIC):v1.15.0 \
	--output ~/talos-lab/cp1 --force
validate: gen-config
	talosctl validate --mode metal --config ~/talos-lab/cp1/controlplane.yaml