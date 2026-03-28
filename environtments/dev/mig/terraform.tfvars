project_id      = "<project-id>"
region          = "<region>"
zone            = "<zone>"
scope           = "regional" # zonal or regional
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

mig_name                 = "<mig-name>"
create_instance_template = true # false = reuse existing_template_name
template_name            = "<template-name>"
existing_template_name   = ""

machine_type       = "<machine-type>"  # e.g. e2-micro
vm_provision_model = "SPOT"            # STANDARD or SPOT
image_family       = "<image-family>"  # e.g. ubuntu-2204-lts
image_project      = "<image-project>" # e.g. ubuntu-os-cloud
disk_type          = "<disk-type>"
disk_size          = 30
disk_auto_delete   = false

instance_count          = 2
autoscaler_min_replicas = 1
autoscaler_max_replicas = 5
autoscaler_cooldown     = 60
autoscaler_cpu_target   = 0.8
