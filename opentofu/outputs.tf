output "vm_ip" {
  value = uca_server.vm.ipv4
}

output "frontend_url" {
  value = "${var.student_id}.${var.ovh_zone}"
}

output "api_url" {
  value = "api.${var.student_id}.${var.ovh_zone}"
}

output "db_host" {
  value     = clevercloud_addon.database.configurations["MYSQL_ADDON_HOST"]
  sensitive = true
}

output "db_name" {
  value     = clevercloud_addon.database.configurations["MYSQL_ADDON_DB"]
  sensitive = true
}

output "db_user" {
  value     = clevercloud_addon.database.configurations["MYSQL_ADDON_USER"]
  sensitive = true
}

output "db_password" {
  value     = clevercloud_addon.database.configurations["MYSQL_ADDON_PASSWORD"]
  sensitive = true
}
output "db_port" {
  value     = clevercloud_addon.database.configurations["MYSQL_ADDON_PORT"]
  sensitive = true
}
