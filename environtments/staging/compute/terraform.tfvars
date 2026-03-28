project_id      = "<project-id>"
region          = "<region>"
zone            = "<zone>"
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

instance_name      = "<instance-name>"
machine_type       = "<machine-type>"  # e.g. e2-micro, n1-standard-2
vm_provision_model = "STANDARD"        # STANDARD or SPOT
image_family       = "<image-family>"  # e.g. ubuntu-2204-lts
image_project      = "<image-project>" # e.g. ubuntu-os-cloud
disk_type          = "<disk-type>"     # pd-standard, pd-ssd, pd-balanced
disk_size          = 30
disk_auto_delete   = false

enable_snapshot_on_destroy = false
external_ip                = false
network_tags               = []
labels = {
  environment = "staging"
  managed-by  = "terraform"
}
