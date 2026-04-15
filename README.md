# devops-rms-live

K3s(rke) clusters repo. This clusters has rancher running on top of it

## Repo layout
```
devops-rms-live
  sand
    som-01-k3s
    som-01-rancher
    som-01-vsphere
  nonprod
    som-01-k3s
    som-01-rancher
    som-01-vsphere
  prod
    som-01-k3s
    som-01-rancher
    som-01-vsphere
```

## Prerequisites
* Terraform v1.3 (Use [tfenv](https://github.com/tfutils/tfenv))
* Terragrunt v0.39.2 (Use [tgenv](https://github.com/cunymatthieu/tgenv))
* pre-commit ([Install the git hook scripts](https://pre-commit.com/#3-install-the-git-hook-scripts))

### Prepare your env
```shell
$ export VAULT_TOKEN=<token>
$ sso_wrap AdministratorAccess_416223954868
```

Obtain [aws-access-key-id and aws-session-token](https://idtjira.atlassian.net/wiki/spaces/DSD/pages/2601550040/How-To+Login+to+AWS+CLI+with+AWS+SSO)

## Run
### 1. Run one stack
```shell
$ cd sand/som-01-k3s
$ terragrunt apply
```

### 2. Run all stacks within one environment
```shell
$ cd sand
$ terragrunt run-all apply
```

### 3. Run all stacks within the repo
```shell
$ terragrunt run-all apply
```

## Clean up
```shell
$ cd sand/som-01-k3s
$ terragrunt destroy
```
