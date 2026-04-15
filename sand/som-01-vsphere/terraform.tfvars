cluster                    = ["SOM-PROD", "HAL-PROD"][0]
server                     = ["som-vcenter.admin.idt.net", "hal-vcenter.admin.idt.net"][0]
datacenter                 = ["Somerset PROD", "HAL-PROD"][0]
resource_pool              = "rancher-nonprod"
distributed_virtual_switch = "Prod dvSwitch"
network                    = "VLAN 3009"
datastore                  = ["ntap01-ds1b-gf", "ntap02-ds1b-gf"][0]
k3s_template_name          = "c7tpl02"
folder                     = "DevOps"

node_dc = ["som", "hal"][0]

#ansible_playbook = "rancher-sand.yml"

k3s_nodes = [
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 4096
//    name         = "sand-rancher01"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.8.10"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//    //vm_template  = "devops-C7-tpl-2022_03_01_12-55"
//  },
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 4096
//    name         = "sand-rancher02"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.8.11"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 4096
//    name         = "sand-rancher03"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.8.12"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 8192
//    name         = "sand-rancher06"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.8.13"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 8192
//    name         = "sand-rancher07"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.8.14"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 2
//    memory       = 8192
//    name         = "sand-rancher08"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.8.15"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.8.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//    //vm_template = "devops-C7-tpl-2022_05_09_13-20"
//  },
  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher09"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.8.16"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_01_28_13-41"
    firmware = "efi"
  },
  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher11"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.8.18"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_01_28_13-41"
    firmware = "efi"
  },
  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher12"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.8.19"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_01_28_13-41"
    firmware = "efi"
  },
  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher13"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.8.20"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_01_28_13-41"
    firmware = "efi"
  },
  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher14"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.8.21"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_02_12_13-52"
    firmware = "efi"
  },

  {
    dc           = "som"
    num_cpus     = 2
    memory       = 8192
    name         = "sand-rancher15"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.8.22"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.8.254"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ]
    vm_template = "devops-R9-tpl-som-k3s2025_02_12_13-52"
    firmware = "efi"
  },


]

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
