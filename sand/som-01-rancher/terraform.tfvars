openldap_config = {
  bind_dn_username = "bind-dn-username"
  bind_dn_password = "bind-dn-password"
  servers = [
    "ldap101.idt.net"
  ]
  user_search_base               = "ou=People,dc=n2p,dc=com"
  user_object_class              = "person"
  test_username                  = "devops-rancher"
  group_search_base              = "ou=Assets,dc=n2p,dc=com"
  group_object_class             = "posixGroup"
  group_member_user_attribute    = "uid"
  group_dn_attribute             = "memberUid"
  group_member_mapping_attribute = "memberUid"
  nested_group_membership        = true
}

rancher_replicas = 3

helm_config_rancher = {
  chart_name = "rancher"
  version    = "2.9.3"
  repository = "https://releases.rancher.com/server-charts/stable"
  values = <<EOT
resources:
  requests:
    memory: "2Gi"
EOT
}

helm_config_backup_crds = {
  chart_name = "rancher-backup-crd"
  version    = "103.0.1+up4.0.1"
  repository = "https://charts.rancher.io"
}

helm_config_backup = {
  chart_name         = "rancher-backup"
  version            = "103.0.1+up4.0.1"
  repository         = "https://charts.rancher.io"
  s3_backups_enabled = true
  s3_folder_name     = "sand-rancher2-k3s"
}

node_templates = [
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 2048
      cpu_count             = 2
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 2048
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6144
      cpu_count             = 2
      disk_size             = 30720
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-2024_08_22_08-32"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-2024_08_22_08-32"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 8
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  # {
  #   env          = "sand"
  #   name_postfix = "2022_10_13_10-04-som-rke"
  #   config = {
  #     type                  = "vsphere"
  #     vcenter_server        = "som-vcenter.admin.idt.net"
  #     cfgparam              = ["disk.enableUUID=TRUE"]
  #     memory_size           = 4096
  #     cpu_count             = 2
  #     disk_size             = 20480
  #     creation_type         = "template"
  #     vsphere_datacenter    = "Somerset PROD"
  #     vsphere_datastore     = "ntap01-ds1b"
  #     vsphere_network       = "VLAN 3010"
  #     vsphere_host          = "SOM-PROD"
  #     vsphere_folder        = "DevOps"
  #     vsphere_resource_pool = "rancher-nonprod"
  #     vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
  #   }
  # },
  # {
  #   env          = "sand"
  #   name_postfix = "2022_10_13_10-04-som-rke"
  #   config = {
  #     type                  = "vsphere"
  #     vcenter_server        = "som-vcenter.admin.idt.net"
  #     cfgparam              = ["disk.enableUUID=TRUE"]
  #     memory_size           = 8192
  #     cpu_count             = 8
  #     disk_size             = 40960
  #     creation_type         = "template"
  #     vsphere_datacenter    = "Somerset PROD"
  #     vsphere_datastore     = "ntap01-ds1b-gf"
  #     vsphere_network       = "VLAN 3010"
  #     vsphere_host          = "SOM-PROD"
  #     vsphere_folder        = "DevOps"
  #     vsphere_resource_pool = "rancher-nonprod"
  #     vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
  #   }
  # },
  {
    env          = "sand"
    name_postfix = "hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1a-gf"
      vsphere_network       = "VLAN 3007"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 8
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1a-gf"
      vsphere_network       = "VLAN 3007"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "sand"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-2024_08_22_08-32"
    }
  },
  {
    env          = "sand"
    name_postfix = "test-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3010"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-2024_08_22_08-32"
    }
  }
]
namespaces = [
  "cattle-system",
  "cert-manager",
  "cattle-monitoring-system",
  "cattle-resources-system"
]
