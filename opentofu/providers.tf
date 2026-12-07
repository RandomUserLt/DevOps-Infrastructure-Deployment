terraform {
  required_version = ">= 1.8.0"

  required_providers {
    uca = {
      source  = "registry.terraform.io/florian-forestier/uca"
      version = "1.2.2"
    }

    ovh = {
      source = "ovh/ovh"
    }

    clevercloud = {
      source  = "CleverCloud/clevercloud"
      version = "0.4.1"
    }
  }
}

provider "uca" {
  endpoint   = var.uca_endpoint
  user_token = var.uca_user_token
}

provider "ovh" {
  endpoint           = "ovh-eu"
  application_key    = var.ovh_application_key
  application_secret = var.ovh_application_secret
  consumer_key       = var.ovh_consumer_key
}

provider "clevercloud" {
  organisation = var.cc_organisation
  token        = var.cc_token
  secret       = var.cc_secret
}
