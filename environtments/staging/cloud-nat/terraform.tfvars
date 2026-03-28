project_id  = "<project-id>"
region      = "<region>"
vpc_network = "<vpc-network>"

router_name = "<router-name>"
nat_name    = "<nat-name>"

bgp_asn                            = 64514
nat_ip_allocate_option             = "AUTO_ONLY"
source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
subnetworks                        = []

log_config_enable = true
log_config_filter = "ERRORS_ONLY" # ALL, ERRORS_ONLY, TRANSLATIONS_ONLY
