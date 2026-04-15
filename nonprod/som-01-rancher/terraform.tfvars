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
  version    = "103.0.1+up4.0.1"
  repository = "https://charts.rancher.io"
}

helm_config_backup = {
  chart_name         = "rancher-backup"
  version            = "103.0.1+up4.0.1"
  repository         = "https://charts.rancher.io"
  s3_backups_enabled = true
  s3_folder_name     = "nonprod-rancher2-k3s"
}

node_templates = [
    {
      env = "nonprod"
      name_postfix = "dpc-som-rke"
      engine = {
        install_url = "none"
      }
      config = {
        type                  = "vsphere"
        vcenter_server        = "som-vcenter.admin.idt.net"
        cfgparam              = ["disk.enableUUID=TRUE"]
        memory_size           = 8192
        cpu_count             = 4
        disk_size             = 61440
        creation_type         = "template"
        vsphere_datacenter    = "Somerset PROD"
        vsphere_datastore     = "ntap01-ds1a-gf"
        vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
        vsphere_host          = "SOM-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
        cloud_cred_id         = "cattle-global-data:cc-b248n"
        tags                  = ["tech:application_group=mtu-services"]
      }
  },
  # Line 61 : vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
  {
      env = "nonprod"
      name_postfix = "dpc-som-rke"
      engine = {
        install_url = "none"
      }
      config = {
        type                  = "vsphere"
        vcenter_server        = "som-vcenter.admin.idt.net"
        cfgparam              = ["disk.enableUUID=TRUE"]
        memory_size           = 8192
        cpu_count             = 4
        disk_size             = 81920
        creation_type         = "template"
        vsphere_datacenter    = "Somerset PROD"
        vsphere_datastore     = "ntap01-ds1a-gf"
        vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
        vsphere_host          = "SOM-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
        cloud_cred_id         = "cattle-global-data:cc-b248n"
        tags                  = ["tech:application_group=mtu-services"]
      }
  },
  {
      env = "nonprod"
      name_postfix = "dpc-som-rke"
      engine = {
        install_url = "none"
      }
      config = {
        type                  = "vsphere"
        vcenter_server        = "som-vcenter.admin.idt.net"
        cfgparam              = ["disk.enableUUID=TRUE"]
        memory_size           = 16384
        cpu_count             = 4
        disk_size             = 61440
        creation_type         = "template"
        vsphere_datacenter    = "Somerset PROD"
        vsphere_datastore     = "ntap01-ds1a-gf"
        vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
        vsphere_host          = "SOM-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
        cloud_cred_id         = "cattle-global-data:cc-b248n"
        tags                  = ["tech:application_group=mtu-services"]
      },
  },
  {
    env = "nonprod"
    name_postfix = "mtu-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1a-gf"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
      cloud_cred_id         = "cattle-global-data:cc-b248n"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "mtu"}
  },
  {
    env = "nonprod"
    name_postfix = "wcs-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1a-gf"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
      cloud_cred_id         = "cattle-global-data:cc-b248n"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "wcs"}
  },
  {
      env = "nonprod"
      name_postfix = "dpc-monitoring-som-rke"
      engine = {
        install_url = "none"
      }
      config = {
        type                  = "vsphere"
        vcenter_server        = "som-vcenter.admin.idt.net"
        cfgparam              = ["disk.enableUUID=TRUE"]
        memory_size           = 16384
        cpu_count             = 4
        disk_size             = 61440
        creation_type         = "template"
        vsphere_datacenter    = "Somerset PROD"
        vsphere_datastore     = "ntap01-ds1a-gf"
        vsphere_network       = "SOM_K8S_NonProd_Nodes_DPC (3109)"
        vsphere_host          = "SOM-PROD"
        vsphere_folder        = "Rancher-DPC"
        vsphere_resource_pool = "rancher-nonprod"
        vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54_COPY"
        cloud_cred_id         = "cattle-global-data:cc-b248n"
        tags                  = ["tech:application_group=mtu-services"]
      },
      labels = {"dedicated": "monitoring"}
  },
  {
    env          = "nonprod"
    name_postfix = "infra-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-xc6x7"
      tags                  = ["tech:application_group=devops_infra", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
  },
  {
    env          = "nonprod"
    name_postfix = "infra-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-xc6x7"
      tags                  = ["tech:application_group=devops_infra", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
  },
  {
    env          = "nonprod"
    name_postfix = "infra-monitoring-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-xc6x7"
      tags                  = ["tech:application_group=devops_infra", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
    labels = {"dedicated": "monitoring"}
  },
  # ADMI rancher-admi based used templates
  # cp, etcd
  {
    env = "nonprod"
    name_postfix = "admi-cp-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_ADMI (3103)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-ctjbz"
    }
  },
  # worker
  {
    env          = "nonprod"
    name_postfix = "admi-general-som-rke"
    engine = {
      install_url = "none"
    }
    config       = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_ADMI (3103)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-ctjbz"
    }
  },
  # worker-batch-jobs
  {
    env          = "nonprod"
    name_postfix = "admi-batch-jobs-som-rke"
    engine = {
      install_url = "none"
    }
    config       = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_ADMI (3103)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-ctjbz"
    },
    labels                = { "node-role.kubernetes.io/worker-batch-jobs": "true"}
  },
  # worker-qas
  {
    env          = "nonprod"
    name_postfix = "admi-qas-som-rke"
    engine = {
      install_url = "none"
    }
    config       = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_ADMI (3103)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-ctjbz"
    },
    labels                = { "node-role.kubernetes.io/worker-qas": "true"}
  },
  # monitoring
  {
    env          = "nonprod"
    name_postfix = "admi-monitoring-som-rke"
    engine = {
      install_url = "none"
    }
    config       = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_ADMI (3103)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-ctjbz"
      tags                  = ["tech:application_group=admi"]
    },
    labels = {"dedicated": "monitoring"}
  },
  ###
  {
    env = "nonprod"
    #type         = "etcd"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    #type         = "controlplane+etcd"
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
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
  },
  {
    env = "nonprod"
    #type         = "regular worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
  },

  # {
  #   env          = "nonprod"
  #   type         = "controlplane"
  #   name_postfix = "som-rke"
  #   config = {
  #     type                  = "vsphere"
  #     vcenter_server        = "som-vcenter.admin.idt.net"
  #     cfgparam              = ["disk.enableUUID=TRUE"]
  #     memory_size           = 8192
  #     cpu_count             = 4
  #     disk_size             = 20480
  #     creation_type         = "template"
  #     vsphere_datacenter    = "Somerset PROD"
  #     vsphere_datastore     = "ntap01-ds1b-gf"
  #     vsphere_network       = "VLAN 3007 (GF)"
  #     vsphere_host          = "SOM-PROD"
  #     vsphere_folder        = "DevOps"
  #     vsphere_resource_pool = "rancher-nonprod"
  #     vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
  #   }
  # },

  {
    env = "nonprod"
    #type         = "worker"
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
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
  },
    {
    env = "nonprod"
    #type         = "worker-monitoring"
    name_postfix = "som-rke-monitoring"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "dedicated": "monitoring"}
  },
  {
    env = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "SOM_K8S_NonProd01 (1192)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    #type         = "worker-sonarqube"
    name_postfix = "som-rke-sonarqube"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "node-role.kubernetes.io/sonarqube": "true"}
  },
  {
    env = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env = "nonprod"
    name_postfix = "jenkins-agents-som-rke-np"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 122880
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "node-role.kubernetes.io/jenkins-agents": "true"}
  },
  {
    env = "nonprod"
    #type         = worker-jenkins-controller
    name_postfix = "som-rke-jenkins"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "node-role.kubernetes.io/jenkins-controller": "true"}
  },
    {
    env = "nonprod"
    name_postfix = "devtools-jen-terra-c-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      tags                  = ["tech:application_group=terra-jenkins", "tech:environment_type=nonprod", "tech:team_name=team_devtools"]
    }
    labels                = { "node-role.kubernetes.io/jenkins-controller": "terra-jenkins"}
  },
  {
    env = "nonprod"
    #type         = worker-jenkinsqe-controller
    name_postfix = "som-rke-jenkinsqe-ctrl"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "node-role.kubernetes.io/jenkinsqe-controller": "true"}
  },
  {
    # https://idtjira.atlassian.net/jira/servicedesk/projects/DSD/queues/custom/77/DSD-2454
    env          = "nonprod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 18432
      cpu_count             = 10
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3038 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-C7-tpl-2023_10_03_07-31"
    }
  },
  {
    env          = "nonprod"
    name_postfix = "gha-default-som-rke-np"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
#       cloud_config          = <<EOF
# #cloud-config
# runcmd:
#   - ip link set dev ens192 mtu 1550
# EOF
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "github-actions-runners-default": "true"}
  },
    {
    env          = "nonprod"
    name_postfix = "gha-large-som-rke-np"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
#       cloud_config          = <<EOF
# #cloud-config
# runcmd:
#   - ip link set dev ens192 mtu 1550
# EOF
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    }
    labels                = { "github-actions-runners-large": "true"}
  },
  {
    env          = "nonprod"
    #type         = "worker-devtools"
    name_postfix = "worker-devtools-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "node-role.kubernetes.io/worker-devtools": "true"}
  },
  {
    env          = "nonprod"
    #type         = "qe-jenkins-worker-performance"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "node-role.kubernetes.io/jenkinsqe-agents": "true", "qe-jenkins-worker-performance": "true"}
  },
  {
    env          = "nonprod"
    #type         = "qe-jenkins-worker-performance"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 20480
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "node-role.kubernetes.io/jenkinsqe-agents": "true", "qe-jenkins-worker-performance": "true"}
  },
  {
    env          = "nonprod"
    #type         = "qe-jenkins-worker-automation"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "node-role.kubernetes.io/jenkinsqe-agents": "true", "qe-jenkins-worker-automation": "true"}
  },
  {
    env          = "nonprod"
    #type         = "qe-jenkins-worker-automation"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 12288
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 3007 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
    },
    labels                = { "node-role.kubernetes.io/jenkinsqe-agents": "true", "qe-jenkins-worker-automation": "true"}
  },
  ### DTC
  {
    env = "nonprod"
    name_postfix = "dtc-cp-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf"="true"
      "team_name"="dtc"
    }
  },
  {
    env = "nonprod"
    name_postfix = "dtc-generic-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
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
    name_postfix = "dtc-data-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes (3091)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-dev"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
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
    env          = "nonprod"
    name_postfix = "dtc-cp-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_dtc_stg (3130)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = { "added-from-tf" = "true" }
  },
  {
    env          = "nonprod"
    name_postfix = "dtc-generic-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_dtc_stg (3130)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf" = "true"
      "team_name"     = "dtc"
      "node_group"    = "generic"
      "workload"      = "generic"
      "ingress"       = "traefik"
      "services_type" = "stateless"
    }
  },
  {
    env          = "nonprod"
    name_postfix = "dtc-cp-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_dtc_stg (3130)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = { "added-from-tf" = "true" }
  },
  {
    env          = "nonprod"
    name_postfix = "dtc-generic-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_dtc_stg (3130)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf" = "true"
      "team_name"     = "dtc"
      "node_group"    = "generic"
      "workload"      = "generic"
      "ingress"       = "traefik"
      "services_type" = "stateless"
    }
  },
  {
    env          = "nonprod"
    name_postfix = "dtc-data-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-nonprod-devops-ds1a"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_dtc_stg (3130)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-stg"
      vsphere_template      = "devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-llpw9"
      tags                  = ["tech:application_group=dtc"]
    },
    labels = {
      "added-from-tf" = "true"
      "team_name"     = "dtc"
      "node_group"    = "data"
      "workload"      = "data"
      "services_type" = "stateless"
    }
  },
  ### DTC END
  {
    env = "nonprod"
    name_postfix = "c05-demo-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_05 (3119)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-cw4f9"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    }
  },
  {
    env = "nonprod"
    name_postfix = "c05-demo-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_05 (3119)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-cw4f9"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
  },
  {
    env = "nonprod"
    name_postfix = "c05-demo-monitoring-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_NonProd_Nodes_05 (3119)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-05"
      vsphere_resource_pool = "rancher-nonprod"
      vsphere_template_path = "/SOM-PROD/vm/DevOps/devops-R9-tpl-som-np2026_01_23_14-54"
      cloud_cred_id         = "cattle-global-data:cc-cw4f9"
      tags                  = ["tech:application_group=demo", "tech:environment_type=qa", "tech:team_name=team_devops_infra"]
    },
    labels = {"dedicated": "monitoring"}
  },


]
namespaces = [
  "cattle-system",
  "cert-manager",
  "cattle-monitoring-system",
  "cattle-resources-system"
]
