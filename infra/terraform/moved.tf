moved {
  from = proxmox_cloned_vm.dc01
  to   = proxmox_cloned_vm.windows_vms["dc01"]
}

moved {
  from = proxmox_cloned_vm.dc02
  to   = proxmox_cloned_vm.windows_vms["dc02"]
}

moved {
  from = proxmox_virtual_environment_container.my_lxc
  to   = proxmox_virtual_environment_container.containers["gitlab"]
}

moved {
  from = proxmox_virtual_environment_vm.OPNsense
  to   = proxmox_virtual_environment_vm.opnsense_vms["opnsense"]
}

moved {
  from = proxmox_network_linux_bridge.vmbr101
  to   = proxmox_network_linux_bridge.bridges["vmbr101"]
}

moved {
  from = proxmox_network_linux_bridge.vmbr102
  to   = proxmox_network_linux_bridge.bridges["vmbr102"]
}

moved {
  from = proxmox_network_linux_bridge.vmbr103
  to   = proxmox_network_linux_bridge.bridges["vmbr103"]
}
