variable "cores" {
  description = "Number of CPU cores for the VM"
  type        = number
}

variable "ram" {
  description = "Amount of RAM in GB for the VM"
  type        = number
}

variable "disk_size" {
  description = "Size of the additional disk in GB"
  type        = number
}

variable "subnet_id" {
  description = "ID of the subnet to place the VM in"
  type        = string
}

variable "ssh_key" {
  description = "SSH public key for VM access"
  type        = string
}

variable "vm_name" {
  description = "Name of the VM"
  type        = string
  default     = "vm-instance"
}

variable "zone" {
  description = "Zone for the VM"
  type        = string
  default     = "ru-central1-a"
}

variable "image_id" {
  description = "Image ID for the VM"
  type        = string
  default     = "fd8vmcue7aajpmeo39kk"  # Ubuntu 22.04
}