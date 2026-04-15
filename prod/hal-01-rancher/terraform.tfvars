openldap_config = {
  bind_dn_username = "bind-dn-username"
  bind_dn_password = "bind-dn-password"
  servers = [
    "ldap.idt.net"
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
}

helm_config_backup_crds = {
  chart_name = "rancher-backup-crd"
  version    = "102.0.2+up3.1.2"
  repository = "https://charts.rancher.io"
}

helm_config_backup = {
  chart_name         = "rancher-backup"
  version            = "102.0.2+up3.1.2"
  repository         = "https://charts.rancher.io"
  s3_backups_enabled = true
  s3_folder_name     = "prod-rancher2-k3s"
}

node_templates = [

  {
    env = "prod"
    name_postfix = "cartools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CarTools (1235)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CarTools"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-jckbd"
      tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
    }
  },
  {
    env = "prod"
    name_postfix = "cartools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CarTools (1235)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CarTools"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-jckbd"
      tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
    },
  },
  {
    env = "prod"
    name_postfix = "cartools-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CarTools (1235)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CarTools"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-jckbd"
      tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "c02-didinv-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_02 (1211)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-9j2tg"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    }
  },
  {
    env = "prod"
    name_postfix = "c02-didinv-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_02 (1211)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-9j2tg"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    },
  },
  {
    env = "prod"
    name_postfix = "c02-didinv-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_02 (1211)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-9j2tg"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke-jenkins"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke-jenkins"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke-jenkins"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 122880
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke-jenkins"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 153600
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 40960
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 49152
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 40960
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 49152
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 16
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  {
    # https://idtjira.atlassian.net/jira/servicedesk/projects/DSD/queues/custom/77/DSD-2454
    env          = "prod"
    #type         = "worker"
    name_postfix = "hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-ds1b-gf"
      vsphere_network       = "HAL_K8S_Prod_CL01"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod-2024_10_21_10-47"
    }
  },
  # ADMI rancher-admi based used templates
  # cp, etcd
  {
    env = "prod"
    name_postfix = "admi-cp-etcd-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_ADMI (1203)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-zdtgg"
      tags                  = ["tech:application_group=admi"]
    },
  },
  # worker
  {
    env = "prod"
    name_postfix = "admi-worker-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_ADMI (1203)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-zdtgg"
      tags                  = ["tech:application_group=admi"]
    },
  },
  # worker-qas
  {
    env = "prod"
    name_postfix = "admi-qas-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_ADMI (1203)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-zdtgg"
      tags                  = ["tech:application_group=admi"]
    },
    labels                = { "node-role.kubernetes.io/worker-qas": "true"}
  },
  # worker-batch-jobs
  {
    env = "prod"
    name_postfix = "admi-batch-jobs-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_ADMI (1203)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-zdtgg"
      tags                  = ["tech:application_group=admi"]
    },
    labels                = { "node-role.kubernetes.io/worker-batch-jobs": "true"}
  },
  # monitoring
  {
    env = "prod"
    name_postfix = "admi-monitoring-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_ADMI (1203)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-zdtgg"
      tags                  = ["tech:application_group=admi"]
    },
    #taints = [{"key"="added-from-tf","value"="true","effect"="NoSchedule"}]
  },
  ###
  ### DTC
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-data-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_utils (1191)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-utils"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="data"
      "workload"="data"
      "services_type"="stateful"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-cp-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="cp"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "ddevops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-generic-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="generic"
      "workload"="generic"
      "ingress"="traefik"
      "services_type"="stateless"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-data-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="data"
      "workload"="data"
      "services_type"="stateful"
    }
  },
  {
    env = "prod"
    name_postfix = "dtc-data-hal-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_dtc_prod (1197)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-czghj"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="data"
      "workload"="data"
      "services_type"="stateful"
    }
  },
  ### DTC END
  {
    env = "prod"
    name_postfix = "csa-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CSA (1202)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-qm52x"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },
  {
    env = "prod"
    name_postfix = "csa-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CSA (1202)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-qm52x"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },
  {
    env = "prod"
    name_postfix = "csa-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CSA (1202)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-qm52x"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },
  {
    env = "prod"
    name_postfix = "csa-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CSA (1202)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-qm52x"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },
  {
    env = "prod"
    name_postfix = "csa-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_CSA (1202)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-qm52x"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "rbill-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_RBill (1200)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-cf66l"
      tags                  = ["tech:application_group=retail-billing"]
    }
  },
  {
    env = "prod"
    name_postfix = "rbill-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_RBill (1200)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-cf66l"
      tags                  = ["tech:application_group=retail-billing"]
    }
  },
  {
    env = "prod"
    name_postfix = "rbill-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_RBill (1200)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-cf66l"
      tags                  = ["tech:application_group=retail-billing"]
    },
  },
  {
    env = "prod"
    name_postfix = "rbill-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_RBill (1200)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-cf66l"
      tags                  = ["tech:application_group=retail-billing"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "dpc-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_DPC (1206)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-749lh"
      tags                  = ["tech:application_group=mtu-services"]
    }
  },
  {
    env = "prod"
    name_postfix = "dpc-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_DPC (1206)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-749lh"
      tags                  = ["tech:application_group=mtu-services"]
    }
  },
  {
    env = "prod"
    name_postfix = "dpc-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_DPC (1206)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-749lh"
      tags                  = ["tech:application_group=mtu-services"]
    },
  },
  {
    env = "prod"
    name_postfix = "mtu-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_DPC (1206)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-749lh"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "mtu"}
  },
  {
    env = "prod"
    name_postfix = "dpc-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_DPC (1206)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-749lh"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "c01-mt-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_01 (1210)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-z5945"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    }
  },
  {
    env = "prod"
    name_postfix = "c01-mt-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_01 (1210)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-z5945"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    },
  },
  {
    env = "prod"
    name_postfix = "c01-mt-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_01 (1210)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-z5945"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "c04-qe-tools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_04 (1213)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-04"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-5gv57"
      tags                  = ["tech:application_group=qe_tools", "tech:lob=tag_team_qe", "tech:team_name=team_qe", "tech:environment_type=prod"]
    }
  },
  {
    env = "prod"
    name_postfix = "c04-qe-tools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_04 (1213)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-04"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-5gv57"
      tags                  = ["tech:application_group=qe_tools", "tech:lob=tag_team_qe", "tech:team_name=team_qe", "tech:environment_type=prod"]
    },
  },
  {
    env = "prod"
    name_postfix = "c04-qe-tools-large-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_04 (1213)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-04"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-5gv57"
      tags                  = ["tech:application_group=qe_tools", "tech:lob=tag_team_qe", "tech:team_name=team_qe", "tech:environment_type=prod"]
    },
  },
  {
    env = "prod"
    name_postfix = "c04-qe-tools-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_04 (1213)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-04"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-5gv57"
      tags                  = ["tech:application_group=qe_tools", "tech:lob=tag_team_qe", "tech:team_name=team_qe", "tech:environment_type=prod"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "svp-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_SVP_PCI (1226)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-xq8jj"
    }
  },
  {
    env = "prod"
    name_postfix = "svp-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_SVP_PCI (1226)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-xq8jj"
    },
  },
  {
    env = "prod"
    name_postfix = "svp-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_Prod_Nodes_SVP_PCI (1226)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      cloud_cred_id         = "cattle-global-data:cc-xq8jj"
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "devtools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    }
  },
  {
    env = "prod"
    name_postfix = "devtools-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
  },
  {
    env = "prod"
    name_postfix = "devtools-monitoring-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "devtools-jen-a-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"node-role.kubernetes.io/jenkins-agents": "true"}
  },
  {
    env = "prod"
    name_postfix = "devtools-gha-l-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"github-actions-runners-large": "true"}
  },
  {
    env = "prod"
    name_postfix = "devtools-gha-l-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"github-actions-runners-large": "true"}
  },
  {
    env = "prod"
    name_postfix = "devtools-jen-c-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"node-role.kubernetes.io/jenkins-controller": "true"}
  },
  {
    env = "prod"
    name_postfix = "devtools-jen-terra-c-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
      tags                  = ["tech:application_group=terra-jenkins", "tech:environment_type=prod", "tech:team_name=team_devtools"]
    }
    labels                = { "node-role.kubernetes.io/jenkins-controller": "terra-jenkins"}
  },
  {
    env = "prod"
    name_postfix = "devtools-w-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1a"
      vsphere_network       = "HAL_K8S_Prod_Nodes_Devtools (1233)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-prod2026_01_21_20-53"
    },
    labels = {"node-role.kubernetes.io/worker-devtools": "true"}
  },

]

namespaces = [
  "cattle-system",
  "cert-manager",
  "cattle-monitoring-system",
  "cattle-resources-system"
]
