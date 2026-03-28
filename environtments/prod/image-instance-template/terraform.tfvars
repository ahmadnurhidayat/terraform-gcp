project_id = "<project-id>"
region     = "<region>"
scope      = "regional" # global or regional

# ── Option A: build image from an existing disk ────────────────────────────
# Use this when you have a disk that was manually configured (e.g. after
# installing software on a VM) and want to bake it into a golden image.
source_disk_name  = "<source-disk-name>"
source_disk_zone  = "<zone>"
image_name        = "<image-name>" # e.g. myapp-v1-20260101
image_description = "<image-description>"

# ── Option B: use an existing image ────────────────────────────────────────
# Comment out Option A above and uncomment this when the image already exists.
# existing_image_name = "<existing-image-name>"

# ── Instance template ──────────────────────────────────────────────────────
template_name         = "<template-name>"
machine_type          = "<machine-type>" # e.g. n1-standard-2
host_project_id       = "<host-project-id>"
vpc_network           = "<vpc-network>"
subnet                = "<subnet>"
service_account_email = "<sa-email>"

vm_provision_model = "STANDARD"
disk_type          = "pd-ssd"
disk_size_gb       = 50
disk_auto_delete   = true
external_ip        = false
network_tags       = ["<tag>"]

metadata_startup_script = ""

labels = {
  environment = "prod"
  managed-by  = "terraform"
}
