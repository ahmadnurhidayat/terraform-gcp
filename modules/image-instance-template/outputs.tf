output "template_name" { value = local.template_name }
output "template_self_link" { value = local.template_self_link }
output "template_id" {
  value = var.scope == "global" ? google_compute_instance_template.global[0].id : google_compute_region_instance_template.regional[0].id
}
output "image_self_link" { value = local.image_self_link }
