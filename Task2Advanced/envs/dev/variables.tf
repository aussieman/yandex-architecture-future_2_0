variable "yandex_token" {
  description = "Yandex Cloud OAuth token"
  type        = string
}

variable "cloud_id" {
  description = "Yandex Cloud ID"
  type        = string
}

variable "folder_id" {
  description = "Yandex Cloud Folder ID"
  type        = string
}

variable "zone" {
  description = "Zone for resources"
  type        = string
  default     = "ru-central1-a"
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
}

variable "ram" {
  description = "Amount of RAM in GB"
  type        = number
}

variable "disk_size" {
  description = "Size of additional disk in GB"
  type        = number
}

variable "subnet_id" {
  description = "Subnet ID"
  type        = string
}

variable "ssh_key" {
  description = "SSH public key"
  type        = string
}

variable "vm_name" {
  description = "Name of the VM"
  type        = string
}

variable "image_id" {
  description = "Image ID"
  type        = string
}

variable "access_key" {
  description = "Access key for Yandex Object Storage"
  type        = string
}

variable "secret_key" {
  description = "Secret key for Yandex Object Storage"
  type        = string
}

variable "backend_bucket" {
  description = "Bucket name for Terraform backend"
  type        = string
}