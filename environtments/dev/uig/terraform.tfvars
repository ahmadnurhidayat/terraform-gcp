project_id      = "<project-id>"
region          = "<region>"
zone            = "<zone>"
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

group_name     = "<group-name>"
instance_names = ["<instance-0>", "<instance-1>"]
machine_type   = "<machine-type>" # e.g. e2-micro

vm_provision_model = "STANDARD"
image_family       = "<image-family>"  # e.g. ubuntu-2204-lts
image_project      = "<image-project>" # e.g. ubuntu-os-cloud
disk_type          = "<disk-type>"
disk_size          = 30

enable_snapshot_on_destroy = false
