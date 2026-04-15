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
  s3_folder_name     = "nonprod-rancher2-k3s"
}

node_templates = [
  {
      env = "nonprod"
      name_postfix = "c04-ve-hal-rke"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_04 (3125)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "hal-k8s-rancher-04"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-lwsgh"
        tags                  = ["tech:team_name=team_ve", "tech:environment_type=nonprod", "tech:application_group=team_ve", "tech:lob=Infra_Telecom", "tech:application=trafficsummarizer"]
      }
  },
  {
      env = "nonprod"
      name_postfix = "c04-ve-hal-rke"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_04 (3125)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "hal-k8s-rancher-04"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-lwsgh"
        tags                  = ["tech:team_name=team_ve", "tech:environment_type=nonprod", "tech:application_group=team_ve", "tech:lob=Infra_Telecom", "tech:application=trafficsummarizer"]
      },
  },
  {
      env = "nonprod"
      name_postfix = "c04-ve-monitoring-hal-rke"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_04 (3125)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "hal-k8s-rancher-04"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-lwsgh"
        tags                  = ["tech:team_name=team_ve", "tech:environment_type=nonprod", "tech:application_group=team_ve", "tech:lob=Infra_Telecom", "tech:application=trafficsummarizer"]      },
      labels = {"dedicated": "monitoring"}
  },
  {
      env = "nonprod"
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
        disk_size             = 61440
        creation_type         = "template"
        vsphere_datacenter    = "HAL-PROD"
        vsphere_datastore     = "ntap02-devops-ds1b"
        vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-8qc9z"
        tags                  = ["tech:application_group=mtu-services"]
      }
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-8qc9z"
        tags                  = ["tech:application_group=mtu-services"]
      }
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-8qc9z"
        tags                  = ["tech:application_group=mtu-services"]
      },
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-8qc9z"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "mtu"}
  },
  {
    env = "nonprod"
    name_postfix = "wcs-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-8qc9z"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "wcs"}
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_DPC (3106)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-8qc9z"
        tags                  = ["tech:application_group=mtu-services"]
      },
      labels = {"dedicated": "monitoring"}
  },
  {
      env = "nonprod"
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
        disk_size             = 20480
        creation_type         = "template"
        vsphere_datacenter    = "HAL-PROD"
        vsphere_datastore     = "ntap02-devops-ds1b"
        vsphere_network       = "HAL_K8S_NonProd_Nodes_CSA (3109)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-CSA"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-xth8d"
        tags                  = ["tech:application_group=csa-services"]
      }
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_CSA (3109)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-CSA"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-xth8d"
        tags                  = ["tech:application_group=csa-services"]
      },
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_CSA (3109)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-CSA"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-xth8d"
        tags                  = ["tech:application_group=csa-services"]
      },
  },
  {
      env = "nonprod"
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
        vsphere_network       = "HAL_K8S_NonProd_Nodes_CSA (3109)"
        vsphere_host          = "HAL-PROD"
        vsphere_folder        = "Rancher-CSA"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-xth8d"
        tags                  = ["tech:application_group=csa-services"]
      },
      labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_RBill (3111)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
        cloud_cred_id         = "cattle-global-data:cc-vv8bw"
      tags                  = ["tech:application_group=retail-billing"]
    }
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_RBill (3111)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-vv8bw"
      tags                  = ["tech:application_group=retail-billing"]
    },
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_RBill (3111)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-vv8bw"
      tags                  = ["tech:application_group=retail-billing"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
    name_postfix = "hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_CL01 (3081)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    }
  },
  {
    env = "nonprod"
    name_postfix = "hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_CL01 (3081)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    }
  },
  {
    env = "nonprod"
    name_postfix = "hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_CL02 (3082)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    }
  },
  {
    env = "nonprod"
    name_postfix = "som-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_CL01 (3081)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    }
  },
  {
    env = "nonprod"
    name_postfix = "svp-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-9c5sw"
    }
  },
  {
    env = "nonprod"
    name_postfix = "svp-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-9c5sw"
    },

  },
  {
    env = "nonprod"
    name_postfix = "svp-apps-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-9c5sw"
    },
    labels = {
      "team_name"="svp"
    }
  },
  {
    env = "nonprod"
    name_postfix = "svp-monitoring-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-9c5sw"
    },
    labels = {"dedicated": "monitoring"}

  },

  # ADMI rancher-admi based used templates
  # cp, etcd
  {
    env = "nonprod"
    name_postfix = "admi-cp-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
    },
  },
  # worker
  {
    env = "nonprod"
    name_postfix = "admi-general-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
    },
  },
  # worker-qas
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
    },
    labels                = { "node-role.kubernetes.io/worker-qas": "true"}
  },
  # worker-batch-jobs
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
    },
    labels                = { "node-role.kubernetes.io/worker-batch-jobs": "true"}
  },
  # monitoring
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
      tags                  = ["tech:application_group=admi"]
    },
    labels = {"dedicated": "monitoring"}
    #taints = [{"key"="added-from-tf","value"="true","effect"="NoSchedule"}]
  },
  # worker-autoscaling
  {
    env = "nonprod"
    name_postfix = "admi-autoscaling-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_ADMI (3112)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-5zs98"
    },
    labels                = { "node-role.kubernetes.io/worker-autoscaling": "true"}
  },
  ###
  ### DTC
  {
    env = "nonprod"
    name_postfix = "dtc-cp-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {"added-from-tf"="true"}
  },
  {
    env = "nonprod"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-data-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-data-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-data-hal-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "hal-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 163840
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes (3097)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-generic-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_stg (3117)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-cp-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_stg (3117)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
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
    env = "nonprod"
    name_postfix = "dtc-cp-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_stg (3117)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
      tags                  = [
       	                        "tech:application_group=dtc",
       	                        "tech:environment_type=stg",
       	                        "tech:lob=dtc_all",
       	                        "tech:team_name=team_dtc_backend"
                              ]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="system"
      "workload"="system"
    }
  },
  {
    env = "nonprod"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_stg (3117)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
      tags                  = [
       	                        "tech:application_group=dtc",
       	                        "tech:environment_type=stg",
       	                        "tech:lob=dtc_all",
       	                        "tech:team_name=team_dtc_backend"
                              ]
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
    env = "nonprod"
    name_postfix = "dtc-data-hal-rke"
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
      vsphere_datastore     = "ntap02-nonprod-devops-ds1a"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_stg (3117)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-x968g"
      tags                  = [
       	                        "tech:application_group=dtc",
       	                        "tech:environment_type=stg",
       	                        "tech:lob=dtc_all",
       	                        "tech:team_name=team_dtc_backend"
                              ]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
      "node_group"="data"
      "workload"="data"
      "services_type"="stateless"
    }
  },
  ### DTC END
  {
    env = "nonprod"
    name_postfix = "c01-mtp-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_01 (3122)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-hdhdm"
      tags                  = ["tech:application_group=money_remittance", "tech:environment_type=dev", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp"]
    }
  },
  {
    env = "nonprod"
    name_postfix = "c01-mtp-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_01 (3122)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-hdhdm"
      tags                  = ["tech:application_group=money_remittance", "tech:environment_type=dev", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp"]
    },
  },
  {
    env = "nonprod"
    name_postfix = "c01-mtp-monitoring-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_01 (3122)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-01"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-hdhdm"
      tags                  = ["tech:application_group=money_remittance", "tech:environment_type=dev", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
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
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_02 (3123)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-bpfls"
      tags                  = ["tech:application_group=didinv", "tech:environment_type=qa", "tech:lob=tech_dev_idt_express", "tech:team_name=team_carrier_idt_exp"]
    }
  },
  {
    env = "nonprod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_02 (3123)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-bpfls"
      tags                  = ["tech:application_group=didinv", "tech:environment_type=qa", "tech:lob=tech_dev_idt_express", "tech:team_name=team_carrier_idt_exp"]
    },
  },
  {
    env = "nonprod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "HAL-PROD"
      vsphere_datastore     = "ntap02-devops-ds1b"
      vsphere_network       = "HAL_K8S_NonProd_Nodes_02 (3123)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-bpfls"
      tags                  = ["tech:application_group=didinv", "tech:environment_type=qa", "tech:lob=tech_dev_idt_express", "tech:team_name=team_carrier_idt_exp"]
    },
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_02 (3123)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-02"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-bpfls"
      tags                  = ["tech:application_group=didinv", "tech:environment_type=qa", "tech:lob=tech_dev_idt_express", "tech:team_name=team_carrier_idt_exp"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
    name_postfix = "c03-cartools-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_03 (3124)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-03"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-grlls"
      tags                  = ["tech:application_group=car-route", "tech:environment_type=qa", "tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools"]
    }
  },
  {
    env = "nonprod"
    name_postfix = "c03-cartools-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_03 (3124)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-03"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-grlls"
      tags                  = ["tech:application_group=car-route", "tech:environment_type=qa", "tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools"]
    },
  },
  {
    env = "nonprod"
    name_postfix = "c03-cartools-monitoring-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_03 (3124)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-03"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-grlls"
      tags                  = ["tech:application_group=car-route", "tech:environment_type=qa", "tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
    name_postfix = "c05-demo-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_05 (3126)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-t9jkl"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    }
  },
  {
    env = "nonprod"
    name_postfix = "c05-demo-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_05 (3126)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-t9jkl"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
  },
  {
    env = "nonprod"
    name_postfix = "c05-demo-monitoring-hal-rke"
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
      vsphere_network       = "HAL_K8S_NonProd_Nodes_05 (3126)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "hal-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      cloud_cred_id         = "cattle-global-data:cc-t9jkl"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    }
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    },
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    },
    labels = {"node-role.kubernetes.io/jenkins-agents": "true"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    },
    labels = {"github-actions-runners-large": "true"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
    },
    labels = {"node-role.kubernetes.io/jenkins-controller": "true"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
      tags                  = ["tech:application_group=terra-jenkins", "tech:environment_type=nonprod", "tech:team_name=team_devtools"]
    }
    labels                = { "node-role.kubernetes.io/jenkins-controller": "terra-jenkins"}
  },
  {
    env = "nonprod"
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
      vsphere_network       = "HAL_K8S_NP_Nodes_DevTools (3145)"
      vsphere_host          = "HAL-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/HAL-PROD/vm/DevOps/devops-R9-tpl-hal-np2026_01_21_12-24"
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
