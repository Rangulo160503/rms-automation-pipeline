cluster                    = ["SOM-PROD", "HAL-PROD"][0]
server                     = ["som-vcenter.admin.idt.net", "hal-vcenter.admin.idt.net"][0]
datacenter                 = ["Somerset PROD", "HAL-PROD"][0]
resource_pool              = "rancher-nonprod"
distributed_virtual_switch = "Prod dvSwitch"
network                    = "VLAN 3006"
datastore                  = ["ntap01-ds1b-gf", "ntap02-ds1b"][0]
k3s_template_name          = "c7tpl02"
folder                     = "DevOps"

node_dc = ["som", "hal"][0]

k3s_nodes = [
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher01"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.4.10"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher02"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.4.11"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher03"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.148.4.12"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher06"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.4.13"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher07"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.4.14"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 16384
//    name         = "np-rancher08"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.148.4.15"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.148.4.254"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher09"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.4.16"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher10"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.4.17"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher11"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.148.4.18"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher12"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.4.19"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher13"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.4.20"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher14"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.148.4.21"
    ipv4_netmask = 24
    ipv4_gateway = "10.148.4.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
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
