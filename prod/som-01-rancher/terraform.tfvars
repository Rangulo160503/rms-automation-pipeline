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
  values = <<EOT
resources:
  limits:
    memory: 8Gi
  requests:
    memory: 1Gi
EOT
}

helm_config_backup_crds = {
  chart_name = "rancher-backup-crd"
  version    = "1.2.0"
  repository = "https://charts.rancher.io"
}

helm_config_backup = {
  chart_name         = "rancher-backup"
  version            = "1.2.0"
  repository         = "https://charts.rancher.io"
  s3_backups_enabled = true
  s3_folder_name     = "prod-rancher2-k3s"
}

node_templates = [
{
  env          = "prod"
  name_postfix = "cartools-som-rke"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_CarTools (1251)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "Rancher-CarTools"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-x2z6b"
    tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
  },
},
{
  env          = "prod"
  name_postfix = "cartools-som-rke"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_CarTools (1251)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "Rancher-CarTools"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-x2z6b"
    tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
  },
},
{
  env          = "prod"
  name_postfix = "cartools-monitoring-som-rke"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_CarTools (1251)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "Rancher-CarTools"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-x2z6b"
    tags                  = ["tech:lob=tech_dev_wholesale", "tech:team_name=team_carrier_tools", "tech:environment_type=prod", "tech:application_group=car-route"]
  },
  labels = {"dedicated": "monitoring"}
},

{
  env          = "prod"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "DevOps"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-hbm2m"
    tags                  = ["tech:application_group=devops_infra", "tech:environment_type=prod", "tech:team_name=team_devops_infra"]
  },
},
{
  env          = "prod"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "DevOps"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-hbm2m"
    tags                  = ["tech:application_group=devops_infra", "tech:environment_type=prod", "tech:team_name=team_devops_infra"]
  },
},
{
  env          = "prod"
  name_postfix = "infra-monitoring-som-rke"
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
    vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
    vsphere_host          = "SOM-PROD"
    vsphere_folder        = "DevOps"
    vsphere_resource_pool = "rancher-prod"
    vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
    cloud_cred_id         = "cattle-global-data:cc-hbm2m"
    tags                  = ["tech:application_group=devops_infra", "tech:environment_type=prod", "tech:team_name=team_devops_infra"]
  },
  labels = {"dedicated": "monitoring"}
},

{
    env          = "prod"
    name_postfix = "c03-didinv-som-rke"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_03 (1228)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-03"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-td5rz"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    }
  },
  {
    env          = "prod"
    name_postfix = "c03-didinv-som-rke"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_03 (1228)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-03"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-td5rz"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    }
  },
  {
    env          = "prod"
    name_postfix = "c03-didinv-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_03 (1228)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-03"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-td5rz"
      tags                  = ["tech:application_group=didinv", "tech:team_name=team_carrier_idt_exp", "tech:environment_type=prod", "tech:lob_id=2292","tech:lob_group=carrier", "tech:lob=tech_dev_idt_express"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env          = "prod"
    #type         = "etcd"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 12288
      cpu_count             = 4
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    name_postfix = "monitoring-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2025_03_17_11-25"
    },
    labels = {"dedicated": "monitoring"}
  },
  # ADMI rancher-admi based used templates
  # cp, etcd
  {
    env = "prod"
    name_postfix = "admi-cp-etcd-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_ADMI (1220)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-js6qh"
      tags                  = ["tech:application_group=admi"]
    }
  },
  # worker
  {
    env          = "prod"
    name_postfix = "admi-worker-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_ADMI (1220)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-js6qh"
      tags                  = ["tech:application_group=admi"]
    }
  },
  # worker-batch-jobs
  {
    env          = "prod"
    name_postfix = "admi-batch-jobs-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_ADMI (1220)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-js6qh"
      tags                  = ["tech:application_group=admi"]
    },
    labels                = { "node-role.kubernetes.io/worker-batch-jobs": "true"}
  },
  # worker-qas
  {
    env          = "prod"
    name_postfix = "admi-qas-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_ADMI (1220)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-js6qh"
      tags                  = ["tech:application_group=admi"]
    },
    labels                = { "node-role.kubernetes.io/worker-qas": "true"}
  },
  # monitoring
  {
    env          = "prod"
    name_postfix = "admi-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_ADMI (1220)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-ADMI"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-js6qh"
      tags                  = ["tech:application_group=admi"]
    }
  },
  ###
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke-jenkins"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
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
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
    {
    env = "prod"
    name_postfix = "devtools-jen-terra-c-som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2025_09_04_11-46"
      tags                  = ["tech:application_group=terra-jenkins", "tech:environment_type=prod", "tech:team_name=team_devtools"]
    }
    labels                = { "node-role.kubernetes.io/jenkins-controller": "terra-jenkins"}
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "jenkins-agents-som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "devtools-workers"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
    labels                = { "node-role.kubernetes.io/jenkins-agents": "true"}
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
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 24576
      cpu_count             = 8
      disk_size             = 153600
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
    }
  },
  {
    env = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 40960
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 49152
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 40960
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 49152
      cpu_count             = 8
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 16
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    # https://idtjira.atlassian.net/jira/servicedesk/projects/DSD/queues/custom/77/DSD-2454
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    }
  },
  {
    # https://idtjira.atlassian.net/jira/servicedesk/projects/DSD/queues/custom/77/DSD-2454
    env          = "prod"
    #type         = "worker"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    },

  },
  {
    env          = "prod"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-qe-som-prod2025_06_26_12-25"
    },
    labels                = { "qe-jenkins-worker-automation": "true", "node-role.kubernetes.io/jenkinsqe-agents": "true"}
  },
  {
    env          = "prod"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-qe-som-prod2025_06_26_12-25"
    },
    labels                = { "qe-jenkins-worker-performance": "true", "node-role.kubernetes.io/jenkinsqe-agents": "true" }
  },
  {
    env          = "prod"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-qe-som-prod2025_06_26_12-25"
    },
    labels                = { "qe-jenkins-worker-automation": "true", "node-role.kubernetes.io/jenkinsqe-agents": "true" }
  },
  {
    env          = "prod"
    name_postfix = "som-rke"
    engine = {
      install_url = "none"
    }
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
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-qe-som-prod2025_06_26_12-25"
    },
    labels                = { "qe-jenkins-worker-performance": "true", "node-role.kubernetes.io/jenkinsqe-agents": "true" }
  },
  {
    env          = "prod"
    #type         = "worker-jenkinsqe-controller"
    name_postfix = "som-rke-jenkinsqe-ctrl"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    },
    labels                  = { "node-role.kubernetes.io/jenkinsqe-controller": "true"}
  },
  {
    env          = "prod"
    name_postfix = "gha-default-som-rke"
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
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "devtools-workers"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    },
    labels                = { "github-actions-runners-default": "true"}
  },
  {
    env          = "prod"
    name_postfix = "gha-large-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 32768
      cpu_count             = 8
      disk_size             = 61440
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-ds1b-gf"
      vsphere_network       = "VLAN 1020 (GF)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "devtools-workers"
      vsphere_template      = "devops-R9-tpl-som-prod-2024_11_05_01-57"
    },
    labels                = { "github-actions-runners-large": "true"}
  },
  ### DTC
  {
    env = "prod"
    name_postfix = "dtc-cp-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 4096
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "dtc-cp-som-rke"
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "dtc-cp-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 6192
      cpu_count             = 2
      disk_size             = 81920
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "dtc-generic-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "dtc-generic-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "dtc-data-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 16384
      cpu_count             = 4
      disk_size             = 102400
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_dtc_prod (1211)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DTC"
      vsphere_resource_pool = "rancher-dtc-prod"
      vsphere_template      = "devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-mqqtm"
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
    name_postfix = "rbill-som-rke"
    engine = {
      install_url = "none"
    }
    config = {
      type                  = "vsphere"
      vcenter_server        = "som-vcenter.admin.idt.net"
      cfgparam              = ["disk.enableUUID=TRUE"]
      memory_size           = 8192
      cpu_count             = 4
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_RBill (1214)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-65c2h"
      tags                  = ["tech:application_group=retail-billing"]
    }
  },
  {
    env = "prod"
    name_postfix = "rbill-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_RBill (1214)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-65c2h"
      tags                  = ["tech:application_group=retail-billing"]
    }
  },
  {
    env = "prod"
    name_postfix = "rbill-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_RBill (1214)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-65c2h"
      tags                  = ["tech:application_group=retail-billing"]
    },
  },
  {
    env = "prod"
    name_postfix = "rbill-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_RBill (1214)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-RBill"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-65c2h"
      tags                  = ["tech:application_group=retail-billing"]
    },
    labels = {"dedicated": "monitoring"}
  },

  {
    env = "prod"
    name_postfix = "csa-som-rke"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_CSA (1218)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-kjc5d"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },

  {
    env = "prod"
    name_postfix = "csa-som-rke"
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
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_CSA (1218)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-kjc5d"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },

  {
    env = "prod"
    name_postfix = "csa-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_CSA (1218)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-kjc5d"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },

  {
    env = "prod"
    name_postfix = "csa-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_CSA (1218)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-kjc5d"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
  },
  {
    env = "prod"
    name_postfix = "csa-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_CSA (1218)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-CSA"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-kjc5d"
      tags                  = ["tech:application_group=csa-services", "tech:environment_type=prod", "tech:lob=tech_dev_br_customer_service", "tech:team_name=team_csa"]
    },
    labels = {"dedicated": "monitoring"}
  },

  {
    env = "prod"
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
      disk_size             = 20480
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_DPC (1224)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qv5dk"
      tags                  = ["tech:application_group=mtu-services"]
    },
  },

  {
    env = "prod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_DPC (1224)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qv5dk"
      tags                  = ["tech:application_group=mtu-services"]
    },
  },

  {
    env = "prod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_DPC (1224)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qv5dk"
      tags                  = ["tech:application_group=mtu-services"]
    },
  },
  {
    env = "prod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_DPC (1224)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qv5dk"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"team": "mtu"}
  },
  {
    env = "prod"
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
      disk_size             = 40960
      creation_type         = "template"
      vsphere_datacenter    = "Somerset PROD"
      vsphere_datastore     = "ntap01-devops-ds1b"
      vsphere_network       = "SOM_K8S_Prod_Nodes_DPC (1224)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-DPC"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qv5dk"
      tags                  = ["tech:application_group=mtu-services"]
    },
    labels = {"dedicated": "monitoring"}
  },

  ####

  {
    env = "prod"
    name_postfix = "c01-mt-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_01 (1226)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qmbfg"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    }
  },
  {
    env = "prod"
    name_postfix = "c01-mt-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_01 (1226)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qmbfg"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    },
  },
  {
    env = "prod"
    name_postfix = "c01-mt-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_01 (1226)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "som-k8s-rancher-02"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-qmbfg"
      tags                  = ["tech:application_group=money_remittance", "tech:lob=tech_dev_money_remittance", "tech:team_name=team_mtp", "tech:environment_type=prod"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "infra-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      tags                  = ["tech:environment_type=prod", "tech:team_name=team_devops_infra"]
    },
  },

  {
    env = "prod"
    name_postfix = "infra-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      tags                  = ["tech:environment_type=prod", "tech:team_name=team_devops_infra"]
    },
  },
  {
    env = "prod"
    name_postfix = "infra-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_Infra (1223)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "DevOps"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      tags                  = ["tech:environment_type=prod", "tech:team_name=team_devops_infra"]
    },
    labels = {"dedicated": "monitoring"}
  },
  {
    env = "prod"
    name_postfix = "svp-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_SVP_PCI (1239)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-95fks"
    },
  },

  {
    env = "prod"
    name_postfix = "svp-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_SVP_PCI (1239)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-95fks"
    },
  },
  {
    env = "prod"
    name_postfix = "svp-monitoring-som-rke"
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
      vsphere_network       = "SOM_K8S_Prod_Nodes_SVP_PCI (1239)"
      vsphere_host          = "SOM-PROD"
      vsphere_folder        = "Rancher-SVP"
      vsphere_resource_pool = "rancher-prod"
      vsphere_template_path = "/Somerset PROD/vm/DevOps/devops-R9-tpl-som-prod2026_01_21_20-39"
      cloud_cred_id         = "cattle-global-data:cc-95fks"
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
