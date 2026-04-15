include "root" {
  path = "${get_repo_root()}/helpers/root_terragrunt.hcl"
}

terraform {
  source = "git@github.com:coretech/idt-terra-rke-module-k3s-provision.git//.?ref=v1.0.0"
}

dependencies {
  paths = ["../hal-01-vsphere"]
}

dependency "vsphere" {
  config_path = "../hal-01-vsphere"
}

inputs = {
  k3s_nodes = dependency.vsphere.outputs.k3s_nodes
}
