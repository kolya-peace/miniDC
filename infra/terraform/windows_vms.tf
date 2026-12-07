resource "proxmox_cloned_vm" "windows_vms" {
  for_each = {
    for name, vm in local.windows : name => vm
    if vm.managed_by == "terraform"
  }

  name      = each.key
  id        = each.value.vmid
  node_name = each.value.node
  tags      = each.value.tags

  purge_on_destroy                     = false
  delete_unreferenced_disks_on_destroy = false
  depends_on                           = [proxmox_network_linux_bridge.bridges]

  clone = {
    source_vm_id = each.value.clone.source_vmid
  }

  network = {
    net0 = {
      bridge = each.value.interfaces.net0.bridge
      model  = each.value.interfaces.net0.model
      tag    = each.value.interfaces.net0.vlan
      firewall = false
    }
  }

  # CPU, RAM, disks and guest agent remain inherited from the template,
  # as in the original resources. Their catalog values are not overrides.
  lifecycle {
    prevent_destroy = true
    ignore_changes = [
    clone.full,
  ]
  }
}
