apiVersion: v1alpha1
kind: LinkConfig
name: {{ index .Node.Data "iface" | default .Data.iface }}
addresses:
  - address: {{ .Node.IP }}/24
routes:
  - gateway: 10.243.2.254
  - gateway: fe80::1
---
apiVersion: v1alpha1
kind: UnattendedInstallConfig
provisioning:
  diskSelector:
    match: disk.dev_path == "{{ index .Node.Data "disk" | default .Data.disk }}"
