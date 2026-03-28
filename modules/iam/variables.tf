variable "project_id" {}

variable "service_accounts" {
  type = map(object({
    display_name = string
    description  = optional(string, "")
  }))
  default = {}
}

variable "project_iam_bindings" {
  type = list(object({
    member = string
    role   = string
  }))
  default = []
}

variable "workload_identity_bindings" {
  type = list(object({
    service_account_id = string # just the email part, e.g. my-sa@project.iam.gserviceaccount.com
    member             = string # e.g. serviceAccount:<project>.svc.id.goog[<namespace>/<ksa>]
  }))
  default = []
}
