variable "env" {
  type = string
}

variable "app_name" {
  type = string
}

variable "location" {
  type = string
}

variable "location_short" {
  type = string
}

variable "api_image" {
  type    = string
  default = "mcr.microsoft.com/k8se/quickstart:latest"
}

variable "api_port" {
  type    = number
  default = 80
}

variable "api_min_replicas" {
  type    = number
  default = 0
}

variable "cf_account_id" {
  type = string
}

variable "cf_zone_id" {
  type = string
}

variable "web_domain" {
  type = string
}

variable "api_domain" {
  type = string
}
