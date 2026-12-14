variable "instance_type" {
    description = "Type d'instance EC2"
    type = string
    default = "t3.micro"
}

variable "key_name" {
    description = "Nom de la paire de clés SSH AWS"
    type = string
    default = "devops-key"
}

variable "ssh_allowed_cidr" {
  description = "IP autorisée en SSH, au format x.x.x.x/32"
  type        = string

  validation {
    condition     = var.ssh_allowed_cidr != "0.0.0.0/0"
    error_message = "Le SSH ne doit pas être ouvert à tout Internet."
  }
}