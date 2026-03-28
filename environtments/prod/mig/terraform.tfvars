project_id      = "<project-id>"
region          = "<region>"
zone            = "<zone>"
scope           = "regional" # zonal or regional
host_project_id = "<host-project-id>"
vpc_network     = "<vpc-network>"
subnet          = "<subnet>"

mig_name                 = "<mig-name>"
create_instance_template = true
template_name            = "<template-name>"
existing_template_name   = ""

machine_type       = "<machine-type>"
vm_provision_model = "STANDARD"
image_family       = "<image-family>"
image_project      = "<image-project>"
disk_type          = "<disk-type>"
disk_size          = 50
disk_auto_delete   = false

instance_count          = 2
autoscaler_min_replicas = 2
autoscaler_max_replicas = 10
autoscaler_cooldown     = 60
autoscaler_cpu_target   = 0.7
