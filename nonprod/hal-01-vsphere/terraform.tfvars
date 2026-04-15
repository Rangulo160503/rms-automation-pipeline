cluster                    = ["SOM-PROD", "HAL-PROD"][1]
server                     = ["som-vcenter.admin.idt.net", "hal-vcenter.admin.idt.net"][1]
datacenter                 = ["Somerset PROD", "HAL-PROD"][1]
resource_pool              = "rancher-nonprod"
distributed_virtual_switch = "Prod dvSwitch"
network                    = "HAL_K3S_NonProd_Rancher (3080)"
datastore                  = ["ntap01-ds1b-gf", "ntap02-ds1b-gf"][1]
k3s_template_name          = "devops-C7-tpl-2024_02_08_08-49"
folder                     = "DevOps"

node_dc = ["som", "hal"][1]

k3s_nodes = [
//  {
//    dc           = "hal"
//    num_cpus     = 8
//    memory       = 16384
//    name         = "np-rancher01-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.158.44.10"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 8
//    memory       = 16384
//    name         = "np-rancher02-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.158.44.11"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware     = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 8
//    memory       = 16384
//    name         = "np-rancher03-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.158.44.12"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware     = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "np-rancher06-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.158.44.13"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware     = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "np-rancher07-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.158.44.14"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware     = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "np-rancher08-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.158.44.15"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.158.44.254"
//    firmware     = "efi"
//    dns_servers = [
//      "10.148.22.1",
//      "10.158.22.1"
//    ]
//  },
  {
    dc           = "hal"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher09-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.158.44.16"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
  },
  {
    dc           = "hal"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher10-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.158.44.17"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
  },
  {
    dc           = "hal"
    num_cpus     = 8
    memory       = 16384
    name         = "np-rancher11-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.158.44.18"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
  },

  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher12-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.158.44.19"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher13-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.158.44.20"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 16384
    name         = "np-rancher14-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.158.44.21"
    ipv4_netmask = 24
    ipv4_gateway = "10.158.44.254"
    firmware     = "efi"
    dns_servers = [
      "10.148.22.1",
      "10.158.22.1"
    ],
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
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
