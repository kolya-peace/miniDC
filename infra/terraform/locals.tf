locals {
  hosts = { for h in yamldecode(file("${path.module}/../topology.yml")).hosts : h.name => h }
}
