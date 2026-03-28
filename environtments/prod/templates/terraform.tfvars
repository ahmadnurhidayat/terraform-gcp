project_id      = "<project-id>"
region          = "<region>"
scope           = "regional" # global or regional
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

template_name      = "<template-name>"
machine_type       = "<machine-type>" # e.g. n1-standard-4
vm_provision_model = "STANDARD"
disk_image         = "projects/<project-id>/global/images/<image-name>"
disk_type          = "<disk-type>" # pd-ssd, pd-standard, pd-balanced
disk_size_gb       = 100
device_name        = "<device-name>"
disk_auto_delete   = true
