resource "proxmox_network_linux_bridge" "bridges" {
  for_each = {
    for name, bridge in local.bridges : name => bridge
    if bridge.managed_by == "terraform"
  }

  node_name  = each.value.node
  name       = each.key
  address    = each.value.address
  comment    = each.value.comment
  vlan_aware = each.value.vlan_aware

  lifecycle {
    prevent_destroy = true
  }
}
