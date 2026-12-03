resource "proxmox_network_linux_bridge" "vmbr101" {
  node_name  = "home-server"
  name       = "vmbr101"
  address    = "172.16.0.254/24"
  comment    = "DC-NAT"
  vlan_aware = true
}
resource "proxmox_network_linux_bridge" "vmbr102" {
  node_name  = "home-server"
  name       = "vmbr102"
  comment    = "OPNsense --> GNS3"
  vlan_aware = true
}
resource "proxmox_network_linux_bridge" "vmbr103" {
  node_name  = "home-server"
  name       = "vmbr103"
  comment    = "ServerLAN"
  vlan_aware = true
}
