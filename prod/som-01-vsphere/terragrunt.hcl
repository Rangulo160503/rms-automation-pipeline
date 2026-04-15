include "root" {
  path = "${get_repo_root()}/helpers/root_terragrunt.hcl"
}

terraform {
  source = "git@github.com:coretech/idt-terra-rke-module-k3s-cluster.git//.?ref=v1.0.0"
}
