rancher_fqdn     = "prod-rancher.ra.idt.net"
ansible_playbook = "rancher-prod.yml"
ansible_config = {
  yml_file_patterns = [
    "roles/{base,download,k3s,prereq,helm}/**/tasks/*.yml",
    "rancher-prod.yml",
    "inventory/group_vars/*.yml"
  ]
}
