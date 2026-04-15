include "root" {
  path = "${get_repo_root()}/helpers/root_terragrunt.hcl"
}

terraform {
  source = "git@github.com:coretech/idt-terra-rke-module-rancher2.git//.?ref=v0.0.18"
}

dependency "k3s" {
  config_path = "../som-01-k3s"
}

inputs = {
  vsphere_servers = {
    vsphere = dependency.k3s.outputs
  }
}
