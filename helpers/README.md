# Helpers

## k3s_providers.tf
Contains the providers for `k3s` stacks.

## vsphere_providers.tf
Contains the providers for `vsphere` stacks.

## root_terragrunt.hcl
Contains all Terragrunt "magic" for this repo. It generates the backend configuration, provider requirements, and
providers themselves based on the path to the child module. Each child module has its own `terragrunt.hcl` file which
includes  this `terragrunt_root.hcl`.
