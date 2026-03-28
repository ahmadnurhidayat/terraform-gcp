project_id = "<project-id>"
region     = "<region>"
vpc_name   = "<vpc-name>"

routing_mode = "REGIONAL"
mtu          = 1460

subnets = {
  "<subnet-name>" = {
    region                = "<region>"
    cidr                  = "<10.x.x.x/xx>"
    private_google_access = true
    # secondary ranges are required if this subnet is used for GKE
    secondary_ranges = [
      # { range_name = "pods",     cidr = "<10.x.x.x/xx>" },
      # { range_name = "services", cidr = "<10.x.x.x/xx>" },
    ]
  }
}

enable_shared_vpc_host      = false
shared_vpc_service_projects = []
