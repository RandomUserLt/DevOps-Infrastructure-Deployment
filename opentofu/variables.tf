variable "project_name" {
  type    = string
  default = "devops-glm"
}

variable "student_id" {
  type = string
}

variable "uca_endpoint" {
  type    = string
  default = "https://cloud-ui.edu.forestier.re/api/"
}

variable "uca_user_token" {
  type      = string
  sensitive = true
}

variable "ssh_public_key" {
  type = string
}

variable "vm_username" {
  type    = string
  default = "ubuntu"
}

variable "ovh_zone" {
  type    = string
  default = "uca-devops.ovh"
}

variable "ovh_application_key" {
  type      = string
  sensitive = true
}

variable "ovh_application_secret" {
  type      = string
  sensitive = true
}

variable "ovh_consumer_key" {
  type      = string
  sensitive = true
}

variable "cc_organisation" {
  type      = string
  sensitive = true
}

variable "cc_token" {
  type      = string
  sensitive = true
}

variable "cc_secret" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type    = string
  default = "acnh-db"
}
