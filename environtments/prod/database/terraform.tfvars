project_id    = "<project-id>"
region        = "<region>"
zone          = "<zone>"
vpc_self_link = "projects/<host-project-id>/global/networks/<vpc-network>"

instance_name    = "<instance-name>"
database_version = "<database-version>" # e.g. MYSQL_8_4 or POSTGRES_17
database_type    = "<mysql|postgresql>"
tier             = "<tier>" # e.g. db-custom-4-7680
user_name        = "<db-username>"

database_flags = [
  { name = "default_time_zone", value = "+07:00" },
  { name = "max_connections", value = "1000" },
]

additional_users = [
  # { name = "<username>", password = "<user-password>", host = "" }
]

# Pass via env vars: export TF_VAR_root_password="..." && export TF_VAR_user_password="..."
root_password = "<root-password>"
user_password = "<user-password>"
