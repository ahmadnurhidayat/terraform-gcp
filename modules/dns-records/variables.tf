variable "project_id" {}
variable "managed_zone" {}
variable "dns_name" {}

variable "records" {
  type = map(object({
    type    = string
    ttl     = number
    rrdatas = list(string)
  }))
}
