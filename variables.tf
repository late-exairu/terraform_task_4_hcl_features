variable "prefix" {
  default = "tfvmex"
}

variable "security_rules" {
  type = list(object({
    name                   = string
    priority               = number
    destination_port_range = string
    source_address_prefix  = optional(string, "*")
  }))

  default = [
    {
      name                   = "AllowSSH"
      priority               = 100
      destination_port_range = "22"
      # source_address_prefix = "YOUR.IP.ADDRESS/32"
    },
    {
      name                   = "AllowHTTP"
      priority               = 110
      destination_port_range = "80"
    }
  ]
}