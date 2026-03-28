# Security Checks for Terraform

This document describes the recommended security scanning tools and practices for this repository.

---

## Tools

### 1. tfsec

Static analysis tool that scans Terraform code for security misconfigurations.

**Install**

```bash
brew install tfsec                        # macOS
curl -s https://raw.githubusercontent.com/aquasecurity/tfsec/master/scripts/install_linux.sh | bash  # Linux
```

**Run**

```bash
# Scan entire repo
tfsec .

# Scan a specific environment
tfsec environtments/prod/compute

# Output as JSON (useful for CI)
tfsec . --format json --out tfsec-results.json

# Ignore a specific check (add inline comment in .tf file)
#tfsec:ignore:google-compute-no-public-ip
```

**Key checks for GCP**

| Check ID | Description |
|---|---|
| `google-compute-no-public-ip` | Instances should not have public IPs |
| `google-compute-enable-shielded-vm` | Shielded VM features should be enabled |
| `google-compute-disk-encryption-customer-key` | Disk encryption with CMEK |
| `google-gke-enable-master-networks` | GKE master authorized networks |
| `google-gke-no-legacy-authentication` | Disable legacy ABAC on GKE |
| `google-sql-no-public-access` | Cloud SQL should not be publicly accessible |
| `google-storage-no-public-access` | GCS buckets should not be public |
| `google-iam-no-privileged-service-accounts` | Avoid binding Owner/Editor roles |

---

### 2. tflint

Linter that catches Terraform errors, deprecated syntax, and provider-specific rule violations.

**Install**

```bash
brew install tflint                       # macOS
curl -s https://raw.githubusercontent.com/terraform-linters/tflint/master/install_linux.sh | bash  # Linux
```

**Configure** — create `.tflint.hcl` at the repo root:

```hcl
plugin "google" {
  enabled = true
  version = "0.27.0"
  source  = "github.com/terraform-linters/tflint-ruleset-google"
}

rule "terraform_naming_convention" {
  enabled = true
}

rule "terraform_required_version" {
  enabled = true
}

rule "terraform_required_providers" {
  enabled = true
}
```

**Run**

```bash
# Initialize plugins
tflint --init

# Lint the whole repo
tflint --recursive

# Lint a single environment
cd environtments/prod/compute && tflint
```

---

### 3. Checkov

Policy-as-code scanner covering Terraform, Kubernetes, and Dockerfiles. Checks against CIS Benchmarks and other frameworks.

**Install**

```bash
pip install checkov
```

**Run**

```bash
# Scan Terraform with GCP checks
checkov -d . --framework terraform

# Show only failed checks
checkov -d . --compact

# Output SARIF for GitHub Code Scanning
checkov -d . --output sarif --output-file-path checkov.sarif

# Skip a specific check (add inline comment)
#checkov:skip=CKV_GCP_32:Reason for skipping
```

**Key CIS GCP checks**

| Check ID | Description |
|---|---|
| `CKV_GCP_25` | Ensure VM disks are encrypted with CMEK |
| `CKV_GCP_32` | Ensure instances are not configured to use default service account |
| `CKV_GCP_38` | Ensure GKE has Private Cluster enabled |
| `CKV_GCP_58` | Ensure GKE nodes are not publicly accessible |
| `CKV_GCP_62` | Ensure Cloud Storage buckets are not anonymously accessible |
| `CKV_GCP_78` | Ensure Cloud SQL does not use public IP |
| `CKV_GCP_84` | Ensure Cloud Armor WAF policy is attached to backend services |

---

### 4. terraform validate + fmt

Built-in Terraform checks — always run before any scan.

```bash
# Format check (non-destructive)
terraform fmt -check -recursive

# Validate all environments
for dir in $(find environtments -name "*.tf" -exec dirname {} \; | sort -u); do
  echo "Validating $dir"
  (cd "$dir" && terraform init -backend=false -input=false && terraform validate)
done
```

---

## Recommended Workflow

### Local (before commit)

```bash
# 1. Format
terraform fmt -recursive

# 2. Lint
tflint --init && tflint --recursive

# 3. Security scan
tfsec .
checkov -d . --framework terraform --compact
```

### CI Pipeline (GitHub Actions example)

```yaml
name: Terraform Security Scan

on:
  pull_request:
    paths:
      - "**.tf"
      - "**.tfvars"

jobs:
  security:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4

      - name: tfsec
        uses: aquasecurity/tfsec-action@v1.0.3
        with:
          soft_fail: false

      - name: tflint
        uses: terraform-linters/setup-tflint@v4
        with:
          tflint_version: latest
      - run: tflint --init && tflint --recursive

      - name: checkov
        uses: bridgecrewio/checkov-action@v12
        with:
          directory: .
          framework: terraform
          output_format: sarif
          output_file_path: checkov.sarif
          soft_fail: false

      - name: Upload SARIF
        uses: github/codeql-action/upload-sarif@v3
        if: always()
        with:
          sarif_file: checkov.sarif
```

---

## Suppressing False Positives

Each tool has its own inline suppression syntax. Use sparingly and always document the reason.

```hcl
resource "google_compute_instance" "example" {
  # tfsec:ignore:google-compute-no-public-ip -- bastion host, intentionally public
  # checkov:skip=CKV_GCP_32:Using a dedicated non-default service account

  network_interface {
    access_config {}
  }
}
```

For project-wide suppressions, use a `.tfsec/config.yml`:

```yaml
exclude:
  - google-compute-disk-encryption-customer-key  # CMEK managed outside Terraform
```

Or a `.checkov.yaml`:

```yaml
skip-check:
  - CKV_GCP_25  # CMEK managed by separate key management process
```

---

## Priority Findings to Fix First

When running these tools for the first time on an existing codebase, address findings in this order:

1. **Public exposure** — any resource with a public IP or public bucket ACL
2. **IAM over-privilege** — Owner/Editor bindings, default service accounts
3. **Encryption** — unencrypted disks, SQL instances without SSL enforcement
4. **GKE hardening** — private cluster, authorized networks, legacy auth disabled
5. **Cloud SQL** — no public IP, SSL required, automated backups enabled
6. **Logging & monitoring** — audit logs enabled, sinks configured
