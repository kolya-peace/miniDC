resource "proxmox_virtual_environment_vm" "opnsense" {

  acpi                                 = true
  bios                                 = "seabios"
  boot_order                           = ["scsi0", "ide2", "net0"]
  delete_unreferenced_disks_on_destroy = false
  description                          = null
  hook_script_file_id                  = null
  keyboard_layout                      = "en-us"
  kvm_arguments                        = null
  machine                              = null
  migrate                              = false
  name                                 = local.opnsense_vm.name
  node_name                            = local.opnsense_vm.node
  on_boot                              = false
  pool_id                              = null
  protection                           = false
  purge_on_destroy                     = false
  reboot                               = false
  reboot_after_update                  = true
  scsi_hardware                        = "virtio-scsi-single"
  started                              = true
  stop_on_destroy                      = false
  tablet_device                        = true
  tags                                 = local.opnsense_vm.tags
  template                             = false
  timeout_clone                        = 1800
  timeout_create                       = 1800
  timeout_migrate                      = 1800
  timeout_reboot                       = 1800
  timeout_shutdown_vm                  = 1800
  timeout_start_vm                     = 1800
  timeout_stop_vm                      = 300
  vm_id                                = local.opnsense_vm.vmid

  depends_on = [proxmox_network_linux_bridge.bridges]
  cdrom {
    file_id   = "local:iso/OPNsense-26.7-dvd-amd64.iso"
    interface = "ide2"
  }
  cpu {
    affinity     = null
    architecture = null
    cores        = local.opnsense_vm.resources.cores
    flags        = []
    hotplugged   = 0
    limit        = 0
    numa         = false
    sockets      = 1
    type         = local.opnsense_vm.cpu.type
  }
  disk {
    aio               = "io_uring"
    backup            = true
    cache             = "none"
    datastore_id      = local.opnsense_vm.storage.datastore
    discard           = "ignore"
    file_format       = local.opnsense_vm.disk.format
    file_id           = null
    import_from       = null
    interface         = local.opnsense_vm.disk.interface
    iothread          = local.opnsense_vm.disk.iothread
    path_in_datastore = "${local.opnsense_vm.vmid}/vm-${local.opnsense_vm.vmid}-disk-0.qcow2"
    queues            = 0
    replicate         = true
    serial            = null
    size              = local.opnsense_vm.resources.disk
    ssd               = false
  }
  memory {
    dedicated      = local.opnsense_vm.resources.mem
    floating       = 0
    hugepages      = null
    keep_hugepages = false
    shared         = 0
  }
  operating_system {
    type = "l26"
  }
  agent {
    enabled = local.opnsense_vm.agent.enabled
    wait_for_ip {
      disabled = true
    }
  }

  network_device {
    bridge      = local.opnsense_vm.interfaces.net0.bridge
    model       = local.opnsense_vm.interfaces.net0.model
    mac_address = local.opnsense_vm.interfaces.net0.mac_address
  }

  network_device {
    bridge      = local.opnsense_vm.interfaces.net1.bridge
    model       = local.opnsense_vm.interfaces.net1.model
    mac_address = local.opnsense_vm.interfaces.net1.mac_address
  }

  lifecycle {
    prevent_destroy = true
  }
}
