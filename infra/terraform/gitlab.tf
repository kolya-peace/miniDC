resource "proxmox_virtual_environment_container" "containers" {
  for_each = {
    for name, container in local.containers : name => container
    if container.managed_by == "terraform"
  }

  vm_id = each.value.vmid

  delete_unreferenced_disks_on_destroy = false
  description                          = null
  environment_variables                = {}
  hook_script_file_id                  = null
  migrate                              = false
  node_name                            = each.value.node
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = false
  start_on_boot                        = false
  started                              = true
  tags                                 = each.value.tags
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = each.value.unprivileged
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = each.value.resources.cores
    limit        = 0
  }
  disk {
    acl           = false
    datastore_id  = each.value.storage.datastore
    mount_options = []
    quota         = false
    replicate     = true
    size          = each.value.resources.disk
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = []
    nesting = each.value.features.nesting
  }
  initialization {
    entrypoint = null
    hostname   = each.value.initialization.hostname
    ip_config {
      ipv4 {
        address = each.value.interfaces.eth0.ipv4.address
        gateway = each.value.interfaces.eth0.ipv4.gateway
      }
    }
  }
  memory {
    dedicated = each.value.resources.mem
    swap      = each.value.resources.swap
  }
  network_interface {
    bridge       = each.value.interfaces.eth0.bridge
    enabled      = true
    firewall     = each.value.interfaces.eth0.firewall
    host_managed = false
    mac_address  = each.value.interfaces.eth0.mac_address
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = each.value.interfaces.eth0.vlan
  }
  operating_system {
    template_file_id = each.value.operating_system.template_file_id
    type             = each.value.operating_system.type
  }

  lifecycle {
    prevent_destroy = true
  }
}
