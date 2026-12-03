resource "proxmox_virtual_environment_vm" "linux_vms" {
  for_each = local.hosts

  name      = each.key
  node_name = "home-server"
  vm_id     = each.value.vmid
  tags      = ["dc", "terraform"]
  clone {
    vm_id = 1000
    full  = false
  }

  cpu { cores = each.value.cores }
  memory { dedicated = each.value.mem }
  disk {
    datastore_id = "local"
    interface    = "scsi0"
    size         = each.value.disk
  }
  network_device {
    bridge  = "vmbr102"
    model   = "virtio"
    vlan_id = each.value.vlan
  }
  initialization {
    ip_config {
      ipv4 {
        address = each.value.ip
        gateway = each.value.ip == "dhcp" ? null : cidrhost(each.value.ip, 1)
      }
    }
    user_account {
      username = "user"
      keys     = [trimspace(file("~/.ssh/id_rsa.pub"))]
    }
  }
  agent {
    enabled = true
    wait_for_ip {
      disabled = true
    }
  }
}
