include "root" {
  path = "${get_repo_root()}/helpers/root_terragrunt.hcl"
}

terraform {
  source = "git@github.com:coretech/idt-terra-rke-module-k3s-provision.git//.?ref=v0.0.6"
}

dependencies {
  paths = ["../som-01-vsphere"]
}

dependency "vsphere" {
  config_path = "../som-01-vsphere"
}

inputs = {
  k3s_nodes = dependency.vsphere.outputs.k3s_nodes
}
