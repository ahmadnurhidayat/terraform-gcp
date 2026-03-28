# Terraform GCP Infrastructure

Reusable and modular Terraform configurations for provisioning infrastructure on **Google Cloud Platform (GCP)**.

---

## Folder Structure

```
.
├── modules/                          # Reusable modules (no state, no provider)
│   ├── compute-instance/             # GCE VM (image family or custom image)
│   ├── instance-template/            # GCE instance template
│   ├── managed-instance-group/       # MIG with optional autoscaler + load balancer
│   ├── unmanaged-instance-group/     # UIG for static instance groups
│   ├── gke-cluster/                  # GKE cluster + node pools
│   ├── cloudsql/                     # Cloud SQL (MySQL / PostgreSQL)
│   ├── dns-records/                  # Cloud DNS record sets (batch via for_each)
│   ├── disk-to-image/                # Snapshot disk to custom image
│   └── argocd-application/           # ArgoCD Application resource
│
└── environtments/                    # Root modules — one folder per resource
    ├── dev/
    │   ├── compute/                  # Template: compute-instance module
    │   ├── database/                 # Template: Cloud SQL module
    │   ├── gke/                      # Template: gke-cluster module
    │   ├── mig/                      # Template: managed-instance-group module
    │   └── uig/                      # Template: unmanaged-instance-group module
    ├── prod/
    │   ├── compute/
    │   ├── database/
    │   ├── gke/
    │   ├── mig/
    │   ├── uig/
    │   ├── dns/                      # Template: dns-records module
    │   └── templates/                # Template: instance-template module
    └── argocd/                       # Template: argocd-application module
```

Each environment folder contains:

```
<module>/
├── versions.tf       # terraform block: required_version, required_providers, backend
├── main.tf           # provider + module call
├── variables.tf      # input variable declarations
├── outputs.tf        # output declarations
└── terraform.tfvars  # actual values (copy and fill in per resource)
```

---

## Prerequisites

- Terraform >= 1.3
- Google Cloud CLI authenticated:
  ```bash
  gcloud auth application-default login
  ```
- GCP APIs enabled:
  - Compute Engine API
  - Cloud SQL Admin API
  - Kubernetes Engine API
  - Cloud DNS API
- IAM permissions to manage the target GCP resources

---

## Usage

### 1. Clone the repository

```bash
git clone git@github.com:ahmadnurhidayat/terraform-gcp.git
cd terraform-gcp
```

### 2. Copy the template for the resource type you want to provision

For example, to create a new dev compute instance:

```bash
cp -r environtments/dev/compute environtments/dev/compute/<your-instance-name>
cd environtments/dev/compute/<your-instance-name>
```

### 3. Update `versions.tf` backend prefix

```hcl
backend "gcs" {
  bucket = "tfstate"
  prefix = "environtments/dev/compute/<your-instance-name>"  # replace placeholder
}
```

### 4. Fill in `terraform.tfvars`

```bash
cp terraform.tfvars terraform.tfvars  # edit with your values
```

For sensitive values (passwords), use environment variables instead of hardcoding:

```bash
export TF_VAR_root_password="your-secret"
```

### 5. Initialize, plan, and apply

```bash
terraform init
terraform plan
terraform apply
```

---

## Modules

| Module                     | Description                                                |
| -------------------------- | ---------------------------------------------------------- |
| `compute-instance`         | GCE VM — supports image family or custom image boot disk   |
| `instance-template`        | GCE instance template for use with MIGs                    |
| `managed-instance-group`   | MIG with autoscaler, optional LB, optional new template    |
| `unmanaged-instance-group` | UIG for static groups (e.g. Solr, Kafka nodes)             |
| `gke-cluster`              | GKE private cluster with configurable node pools           |
| `cloudsql`                 | Cloud SQL MySQL or PostgreSQL via terraform-google-modules |
| `dns-records`              | Batch Cloud DNS A/CNAME records via `for_each`             |
| `disk-to-image`            | Create a custom image from an existing disk                |
| `argocd-application`       | ArgoCD Application resource via argoproj-labs provider     |

---

## Tips

- Each resource has its own state file — copy the template folder per resource, don't share state between resources.
- Use `deletion_protection = true` in production Cloud SQL instances.
- Sensitive values (`root_password`, `argocd_password`) must be passed via `TF_VAR_` env vars — never hardcode in `.tfvars`.
- For MIGs: set `create_instance_template = false` and provide `existing_template_name` to reuse a pre-built template.
- For compute instances: use `image_family` + `image_project` for managed images, or `custom_image` for a specific snapshot.

---

## References

- [terraform-google-modules](https://github.com/terraform-google-modules)
- [Google Cloud Terraform Docs](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [ArgoCD Terraform Provider](https://registry.terraform.io/providers/argoproj-labs/argocd/latest/docs)
