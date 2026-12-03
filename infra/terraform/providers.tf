provider "proxmox" {
  endpoint  = var.server_ip
  api_token = var.api_key
  insecure  = true
  ssh {
    agent    = true
    username = "root"
  }
}
