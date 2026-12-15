resource "proxmox_virtual_environment_vm" "linux_vms" {
  for_each = {
    for name, vm in local.linux : name => vm
    if vm.managed_by == "terraform"
  }

  name      = each.key
  node_name = each.value.node
  vm_id     = each.value.vmid
  tags      = each.value.tags

  depends_on = [proxmox_network_linux_bridge.bridges]

  clone {
    vm_id = each.value.clone.source_vmid
    full  = each.value.clone.full
  }

  cpu {
    cores = each.value.resources.cores
  }

  memory {
    dedicated = each.value.resources.mem
  }

  disk {
    datastore_id = each.value.storage.datastore
    interface    = "scsi0"
    size         = each.value.resources.disk
  }

  network_device {
    bridge  = each.value.interfaces.net0.bridge
    model   = each.value.interfaces.net0.model
    vlan_id = each.value.interfaces.net0.vlan
    firewall = false
  }

  initialization {
    ip_config {
      ipv4 {
        address = each.value.interfaces.net0.ipv4.address
        gateway = each.value.interfaces.net0.ipv4.gateway
      }
    }

    user_account {
      username = each.value.initialization.username
      keys     = [trimspace(file(var.ssh_public_key))]
    }
  }

  agent {
    enabled = true
    wait_for_ip {
      disabled = true
    }
  }

  lifecycle {
    prevent_destroy = true
  }
}
