resource "uca_server" "vm" {
  name     = var.project_name
  username = var.vm_username
  ssh_key  = var.ssh_public_key
}
resource "uca_security_group" "web_sg" {
  name = "${var.project_name}-sg"
}

resource "uca_security_rule" "allow_ssh" {
  security_group_id = uca_security_group.web_sg.id
  name              = "allow-ssh"
  description       = "Allow SSH"
  protocol          = "TCP"
  port              = 22
  direction         = "inbound"
  ip_range          = "0.0.0.0/0"
}

resource "uca_security_rule" "allow_http" {
  security_group_id = uca_security_group.web_sg.id
  name              = "allow-http"
  description       = "Allow HTTP"
  protocol          = "TCP"
  port              = 80
  direction         = "inbound"
  ip_range          = "0.0.0.0/0"
}

resource "uca_security_rule" "allow_https" {
  security_group_id = uca_security_group.web_sg.id
  name              = "allow-https"
  description       = "Allow HTTPS"
  protocol          = "TCP"
  port              = 443
  direction         = "inbound"
  ip_range          = "0.0.0.0/0"
}

resource "uca_security_group_attachment" "vm_attach" {
  security_group_id = uca_security_group.web_sg.id
  server_id         = uca_server.vm.id
}

variable "db_addon_name" {
  type    = string
  default = "acnh-db" 
}
resource "clevercloud_addon" "database" {
  name                 = var.db_addon_name
  plan                 = "dev"
  third_party_provider = "mysql-addon" 
  region               = "par"
}
resource "ovh_domain_zone_record" "front_dns" {
  zone      = var.ovh_zone
  subdomain = var.student_id
  fieldtype = "A"
  ttl       = 3600
  target    = uca_server.vm.ipv4
}

resource "ovh_domain_zone_record" "api_dns" {
  zone      = var.ovh_zone
  subdomain = "api.${var.student_id}"
  fieldtype = "A"
  ttl       = 3600
  target    = uca_server.vm.ipv4
}
