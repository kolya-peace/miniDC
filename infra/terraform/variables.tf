variable "api_key" {
  description = "API ключ"
  type        = string
  sensitive   = true
}

variable "server_ip" {
  description = "IP-адрес сервера"
  type        = string
  sensitive   = true
}


variable "ssh_public_key" {
  description = "Existing public SSH key for cloud-init Linux users"
  type        = string
  nullable    = false
}
