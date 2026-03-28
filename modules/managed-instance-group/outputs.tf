output "mig_name" { value = local.mig_name }
output "mig_self_link" { value = local.mig_self_link }
output "mig_id" { value = local.mig_id }
output "instance_group" { value = local.instance_group }
output "template_name" {
  value = var.create_instance_template ? google_compute_instance_template.this[0].name : var.existing_template_name
}
