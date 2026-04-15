rancher_fqdn     = "prod-rancher-hal.ra.idt.net"
ansible_playbook = "rancher-prod-hal.yml"
ansible_config = {
  yml_file_patterns = [
    "roles/{base,download,k3s,prereq,helm}/**/tasks/*.yml",
    "rancher-prod-hal.yml",
    "inventory/group_vars/*.yml"
  ]
}
