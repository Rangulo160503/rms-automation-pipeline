cluster                    = ["SOM-PROD", "HAL-PROD"][1]
server                     = ["som-vcenter.admin.idt.net", "hal-vcenter.admin.idt.net"][1]
datacenter                 = ["Somerset PROD", "HAL-PROD"][1]
resource_pool              = "rancher-prod"
distributed_virtual_switch = "Prod dvSwitch"
network                    = "HAL_K3S_Prod_Rancher"
datastore                  = ["ntap01-ds1b", "ntap02-ds1b-gf"][1]
k3s_template_name          = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
folder                     = "DevOps"

node_dc = ["som", "hal"][1]

k3s_nodes = [
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher01-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.58.90.10"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher02-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.58.90.11"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher03-hal-k3s"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.58.90.12"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher06-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.58.90.13"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher07-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.58.90.14"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
//  {
//    dc           = "hal"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher08-hal-k3s"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.58.90.15"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.58.90.254"
//    dns_servers = [
//      "10.48.22.1",
//      "10.58.22.1"
//    ]
//    firmware = "efi"
//  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher09-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.58.90.16"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher10-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.58.90.17"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher11-hal-k3s"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.58.90.18"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher12-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.58.90.19"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher13-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.58.90.20"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
  {
    dc           = "hal"
    num_cpus     = 4
    memory       = 8192
    name         = "prod-rancher14-hal-k3s"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.58.90.21"
    ipv4_netmask = 24
    ipv4_gateway = "10.58.90.254"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ]
    vm_template = "devops-R9-tpl-hal-prod-k3s2025_02_13_09-36"
    firmware = "efi"
  },
]
