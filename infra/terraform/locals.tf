locals {
  topology = yamldecode(file("${path.module}/../topology.yaml"))
  bridges  = local.topology.bridges

  linux = yamldecode(
    file("${path.module}/../definitions/linux.yaml")
  ).linux

  windows = yamldecode(
    file("${path.module}/../definitions/windows.yaml")
  ).windows

  containers = yamldecode(
    file("${path.module}/../definitions/containers.yaml")
  ).containers

  firewalls = yamldecode(
    file("${path.module}/../definitions/opnsense.yaml")
  ).firewalls

  opnsense_vm = local.firewalls.opnsense
}
