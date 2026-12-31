SCHEMATIC=147f877cf38d10360c07c4d2e3f7eb97400c5b7e2116af78f625eef20851e99d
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
gen-worker1: SCHEMATIC=e1e5938b27c67eaaa136ac5ba1466131250b92d0adc56db5932cea6dc5f6dbeb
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
gen-worker3: SCHEMATIC=3f552d895931839cd4af4bece0cafebccc32c13d11f09b9ae461d4c44d03b275
gen-worker3:
	$(COMMON_OPTS) \
	--config-patch-worker @patches/worker3.yaml \
	--output-types worker \
	--output ~/talos-lab/worker3.yaml --force
validate-worker3: gen-worker3
	talosctl validate --mode metal --config ~/talos-lab/worker3.yaml
gen-storage1:
	$(COMMON_OPTS) \
	--config-patch-worker @patches/storage1.yaml \
	--output-types worker \
	--output ~/talos-lab/storage1.yaml --force
validate-storage1: gen-storage1
	talosctl validate --mode metal --config ~/talos-lab/storage1.yaml
