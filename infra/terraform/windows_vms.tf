resource "proxmox_cloned_vm" "dc01" {
  tags = ["dc", "terraform"]
  clone = {
    source_vm_id = 3000
    full         = true
  }
  name      = "dc01"
  id        = 509
  node_name = "home-server"
  network = {
    net0 = {
      bridge = "vmbr102"
      model  = "virtio"
      tag    = 20
    }
  }
}
resource "proxmox_cloned_vm" "dc02" {
  tags = ["dc", "terraform"]
  clone = {
    source_vm_id = 3000
    full         = true
  }
  name      = "dc02"
  id        = 510
  node_name = "home-server"
  network = {
    net0 = {
      bridge = "vmbr102"
      model  = "virtio"
      tag    = 20
    }
  }
}
