data "vault_generic_secret" "this" {
  for_each = var.vault["secrets"]

  path = each.value["path"]
}


provider "vsphere" {
  user = "am\\${var.vault["secrets"]["vsphere_admin_user"]["key"]}"
  password = sensitive(
    data.vault_generic_secret.this["vsphere_admin_user"].data[var.vault["secrets"]["vsphere_admin_user"]["key"]]
  )
  vsphere_server       = var.server
  allow_unverified_ssl = true
}

provider "vsphere" {
  alias = "som"
  user  = "am\\${var.vault["secrets"]["vsphere_admin_user"]["key"]}"
  password = sensitive(
    data.vault_generic_secret.this["vsphere_admin_user"].data[var.vault["secrets"]["vsphere_admin_user"]["key"]]
  )
  vsphere_server       = var.server
  allow_unverified_ssl = true
}

provider "vsphere" {
  alias = "hal"
  user  = "am\\${var.vault["secrets"]["vsphere_admin_user"]["key"]}"
  password = sensitive(
    data.vault_generic_secret.this["vsphere_admin_user"].data[var.vault["secrets"]["vsphere_admin_user"]["key"]]
  )
  vsphere_server       = "hal-vcenter.admin.idt.net"
  allow_unverified_ssl = true
}

provider "vault" {
  address = var.vault["server_url"]
}
