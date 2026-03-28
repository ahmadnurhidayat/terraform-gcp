# How to use these templates

Each folder is a **ready-to-copy template** for one resource. Follow these steps every time you provision a new resource.

---

## Steps

### 1. Copy the template folder

```bash
# Pattern: environtments/<env>/<module>/<resource-name>
cp -r environtments/prod/compute environtments/prod/compute/<your-vm-name>
cd environtments/prod/compute/<your-vm-name>
```

### 2. Update the backend prefix in `versions.tf`

Replace the `<placeholder>` with your resource name. This must be **unique** per resource.

```hcl
backend "gcs" {
  bucket = "tfstate"
  prefix = "environtments/prod/compute/<your-vm-name>"  # ← change this
}
```

### 3. Fill in `terraform.tfvars`

Replace every `"<placeholder>"` with a real value.

For sensitive values, use environment variables instead of hardcoding:

```bash
export TF_VAR_root_password="your-secret"
export TF_VAR_user_password="your-secret"
```

### 4. Apply

```bash
terraform init
terraform plan
terraform apply
```

---

## Environment guide

| Environment | Purpose | Key differences vs dev |
|---|---|---|
| `dev/` | Development workloads | SPOT VMs, BASIC tier Redis, deletion_protection=false |
| `staging/` | Pre-production mirror | STANDARD_HA Redis, mirrors prod config |
| `prod/` | Production workloads | STANDARD VMs, STANDARD_HA Redis, deletion_protection=true, snapshots enabled |
| `argocd/install/` | Deploy ArgoCD server | Run once per cluster |
| `argocd/app/` | Deploy ArgoCD applications | Run per service |

---

## Naming convention

```
environtments/<env>/<module-type>/<resource-name>/
```

Examples:
```
environtments/prod/compute/api-server-1/
environtments/prod/database/mysql-orders/
environtments/prod/gke/main-cluster/
environtments/staging/compute/api-server-1/
```

Keep resource names consistent across environments for easy diffing.
