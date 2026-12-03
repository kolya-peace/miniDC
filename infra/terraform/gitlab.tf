resource "proxmox_virtual_environment_container" "my_lxc" {
  delete_unreferenced_disks_on_destroy = false
  description                          = null
  environment_variables                = {}
  hook_script_file_id                  = null
  migrate                              = false
  node_name                            = "home-server"
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = true
  start_on_boot                        = false
  started                              = true
  tags                                 = []
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_delete                       = 60
  timeout_migrate                      = 1800
  timeout_update                       = 1800
  unprivileged                         = true
  console {
    enabled   = true
    tty_count = 2
    type      = "tty"
  }
  cpu {
    architecture = "amd64"
    cores        = 4
    limit        = 0
  }
  disk {
    acl           = false
    datastore_id  = "local"
    mount_options = []
    quota         = false
    replicate     = true
    size          = 16
  }
  features {
    fuse    = false
    keyctl  = false
    mknod   = false
    mount   = []
    nesting = true
  }
  initialization {
    entrypoint = null
    hostname   = "gitlab"
    ip_config {
      ipv4 {
        address = "dhcp"
      }
    }
  }
  memory {
    dedicated = 6144
    swap      = 4096
  }
  network_interface {
    bridge       = "vmbr1"
    enabled      = true
    firewall     = true
    host_managed = false
    mac_address  = "BC:24:11:7D:99:9D"
    mtu          = 0
    name         = "eth0"
    rate_limit   = 0
    vlan_id      = 0
  }
  operating_system {
    template_file_id = ""
    type             = "debian"
  }
}
