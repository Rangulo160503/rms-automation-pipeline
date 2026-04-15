cluster                    = ["SOM-PROD", "HAL-PROD"][0]
server                     = ["som-vcenter.admin.idt.net", "hal-vcenter.admin.idt.net"][0]
datacenter                 = ["Somerset PROD", "HAL-PROD"][0]
resource_pool              = "rancher-prod"
distributed_virtual_switch = "Prod dvSwitch"
network                    = "VLAN 1019 (GF)"
datastore                  = ["ntap01-ds1b-gf", "ntap02-ds1b"][0]
k3s_template_name          = "c7tpl02"
folder                     = "DevOps"

node_dc = ["som", "hal"][0]

k3s_nodes = [
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher01"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.48.13.10"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher02"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.48.13.11"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 4
//    memory       = 8192
//    name         = "prod-rancher03"
//    type         = "main"
//    disk_size    = 30
//    ipv4_address = "10.48.13.12"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 8
//    memory       = 24576
//    name         = "prod-rancher06"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.48.13.13"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 8
//    memory       = 24576
//    name         = "prod-rancher07"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.48.13.14"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
//  {
//    dc           = "som"
//    num_cpus     = 8
//    memory       = 24576
//    name         = "prod-rancher08"
//    type         = "node"
//    disk_size    = 60
//    ipv4_address = "10.48.13.15"
//    ipv4_netmask = 24
//    ipv4_gateway = "10.48.13.254"
//    dns_servers = [
//      "169.132.200.1",
//      "206.20.200.1"
//    ]
//  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "prod-rancher09"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.48.13.16"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"

  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "prod-rancher10"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.48.13.17"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"

  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 16384
    name         = "prod-rancher11"
    type         = "main"
    disk_size    = 60
    ipv4_address = "10.48.13.18"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"

  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 24576
    name         = "prod-rancher12"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.48.13.19"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 24576
    name         = "prod-rancher13"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.48.13.20"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },
  {
    dc           = "som"
    num_cpus     = 8
    memory       = 24576
    name         = "prod-rancher14"
    type         = "node"
    disk_size    = 60
    ipv4_address = "10.48.13.21"
    ipv4_netmask = 24
    ipv4_gateway = "10.48.13.254"
    firmware     = "efi"
    dns_servers = [
      "10.48.22.1",
      "10.58.22.1"
    ],
    vm_template = "devops-R9-tpl-som-prod-k3s2025_02_24_13-28"
  },


]
