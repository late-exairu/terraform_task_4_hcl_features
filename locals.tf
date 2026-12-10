# locals.tf
locals {
  common_tags = {
    environment = "staging"
    owner       = "devops"
    project     = "tfvmex"
  }
}

locals {
  network_interface_names = ["interface1", "interface2", "interface3"]
}