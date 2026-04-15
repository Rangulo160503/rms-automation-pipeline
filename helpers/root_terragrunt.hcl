locals {
  root_repo_path    = get_repo_root() // absolute root repo path
  root_repo_name    = "devops-rms-live" // this repo name
  child_module_path = get_terragrunt_dir() // absolute child repo path

  layout      = trimprefix(local.child_module_path, "${local.root_repo_path}/") // prod/som-01-k3s
  layout_list = split("/", local.layout)

  env        = local.layout_list[0] // sand, prod
  stack_name = local.layout_list[1] // som-01-k3s

  stack_name_list = split("-", local.stack_name)
  location        = local.stack_name_list[0] // som, hal
  serial_number   = local.stack_name_list[1] // 01, 02
  type            = local.stack_name_list[2] // k3s, rancher
}

remote_state {
  backend = "s3"
  generate = {
    path      = "backend.tf"
    if_exists = "overwrite_terragrunt"
  }
  config = {
    encrypt  = true
    role_arn = "arn:aws:iam::416223954868:role/terraform/idt-apply"
    region   = "us-east-1"
    bucket   = "idt-terraform-states"
    key      = join("/", [local.root_repo_name, local.layout, "terraform.tfstate"])
  }
}

generate "providers" {
  path      = "providers.tf"
  if_exists = local.type == "rancher" ? "skip" : "overwrite_terragrunt"
  contents  = local.type == "k3s" || local.type == "vsphere" ? file(join("/", [local.root_repo_path, "helpers", "${local.type}_providers.tf.tpl"])) : "# no providers yet :("
}
