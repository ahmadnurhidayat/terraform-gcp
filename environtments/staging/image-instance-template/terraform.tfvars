project_id = "<project-id>"
region     = "<region>"
scope      = "regional" # global or regional

# ── Option A: build image from an existing disk ────────────────────────────
source_disk_name  = "<source-disk-name>"
source_disk_zone  = "<zone>"
image_name        = "<image-name>"
image_description = "<image-description>"

# ── Option B: use an existing image ────────────────────────────────────────
# existing_image_name = "<existing-image-name>"

# ── Instance template ──────────────────────────────────────────────────────
template_name         = "<template-name>"
machine_type          = "<machine-type>"
host_project_id       = "<host-project-id>"
vpc_network           = "<vpc-network>"
subnet                = "<subnet>"
service_account_email = "<sa-email>"

vm_provision_model = "SPOT"
disk_type          = "pd-ssd"
disk_size_gb       = 50
disk_auto_delete   = true
external_ip        = false
network_tags       = ["<tag>"]

metadata_startup_script = ""

labels = {
  environment = "staging"
  managed-by  = "terraform"
}
