rancher_fqdn     = "np-rancher-hal.ra.idt.net"
ansible_playbook = "rancher-nonprod-hal.yml"
ansible_config = {
  yml_file_patterns = [
    "roles/{base,download,k3s,prereq,helm}/**/tasks/*.yml",
    "rancher-nonprod-hal.yml",
    "inventory/group_vars/*.yml"
  ]
}

vault = {
  server_url = "https://vault.aws-prod.idt.net" #should be updated to QA Vault
  secrets = {
    vsphere_admin_user = {
      path = "kv/core/team_devops/active_directory/users"
      key  = "devops-terraform"
    }
    ssh_private_key = {
      path = "kv/core/team_devops/rancher/devops-ssh-key"
      key  = "ssh_private_key"
    }
  }
}
