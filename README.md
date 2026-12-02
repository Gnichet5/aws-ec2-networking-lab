# aws-ec2-networking-lab

Hands-on AWS infrastructure lab covering EC2, VPC networking, security groups, AWS Systems Manager Session Manager, connectivity troubleshooting, and cost-controlled teardown.

> **Reconstruction Note:** The original lab was executed in the AWS Console/CLI without local files preserved on disk. This repository reconstructs the reproducible scripts, architecture documentation, and troubleshooting runbooks based on the original lab specifications.

---

## 1. Overview
This lab demonstrates foundational AWS networking and compute provisioning: deploying an Apache HTTP server on an EC2 instance inside a custom VPC (`10.20.0.0/16`), validating public HTTP access on port `80`, administering the instance via **AWS Systems Manager Session Manager** (no SSH key/port 22 exposure), and diagnosing `Connection refused` vs. `Connection timeout` failures.

## 2. Problem Statement
Misconfigured route tables, missing Internet Gateways, restrictive Security Groups, or stopped web services all look like "the site is down" to an end user, yet require completely different fixes. Separating **network reachability** from **application health** is essential for fast troubleshooting.

## 3. Architecture

```mermaid
flowchart LR
    Client["HTTP Client"] -->|TCP :80| IGW["Internet Gateway"]
    IGW --> RT["Public Route Table (0.0.0.0/0 -> IGW)"]
    RT --> Subnet["Public Subnet (10.20.1.0/24)"]
    Subnet --> SG["Security Group (Allow TCP :80)"]
    SG --> EC2["EC2 Instance (Amazon Linux / Apache httpd)"]
    Admin["Operator"] -->|IAM + SSM Agent| SSM["AWS Systems Manager Session Manager"]
    SSM --> EC2
```

## 4. Technologies
- Amazon VPC (`10.20.0.0/16`), Public Subnet (`10.20.1.0/24`), Internet Gateway, Route Table
- Amazon EC2 + Security Groups
- Apache HTTP Server (`httpd`)
- AWS Systems Manager Session Manager (SSM)
- Bash / PowerShell diagnostic scripts

## 5. Engineering Decisions
- **Session Manager over SSH:** Avoids opening TCP `22` to `0.0.0.0/0` and eliminates managing `.pem` private keys.
- **Custom VPC (`10.20.0.0/16`):** Isolates lab resources from the default VPC and makes routing explicit.
- **Explicit Teardown:** Terminates EC2 and cleans up network resources after validation to keep costs at zero/minimal.

## 6. Prerequisites
- AWS Account (for live execution; **not** required to review scripts/docs)
- AWS CLI v2 (optional for CLI provisioning)
- IAM Role with `AmazonSSMManagedInstanceCore` attached to the EC2 instance

## 7. Quickstart
1. Provision VPC (`10.20.0.0/16`), public subnet (`10.20.1.0/24`), IGW, and route `0.0.0.0/0 -> igw-id`.
2. Attach Security Group allowing inbound `TCP 80` from your IP or `0.0.0.0/0` (lab only) and no inbound `TCP 22`.
3. Launch EC2 with `AmazonSSMManagedInstanceCore` role and run `scripts/install-apache.sh` as user data or via Session Manager.
4. Validate HTTP with `scripts/validate-http.sh <PUBLIC_IP>`.

## 8. Implementation
- `scripts/install-apache.sh`: Installs, enables, and starts `httpd` with a lab landing page.
- `scripts/validate-http.sh`: Checks DNS/TCP reachability and HTTP `200` response.
- `scripts/diagnose-connectivity.ps1`: Distinguishes `Connection refused` vs `Connection timeout` from Windows PowerShell.

## 9. Validation
- Verified script syntax (`bash -n` / PowerShell AST parser) in the local reconstruction environment (see `evidence/README.md`).

## 10. Observed Results
- Original lab verified HTTP `200 OK` on port `80`, Session Manager shell access without port `22`, and isolated `Connection refused` (stopped `httpd`) vs. `Connection timeout` (blocked Security Group / missing route).

## 11. Troubleshooting
See [docs/troubleshooting.md](docs/troubleshooting.md) for step-by-step diagnosis of `Connection timeout`, `Connection refused`, and SSM agent connectivity.

## 12. Lessons Learned
- A reachable network (`ping`/route/SG) does not guarantee a healthy HTTP application (`httpd` must be listening on `0.0.0.0:80`).
- `Connection timeout` points to routing, NACL, or Security Group drops; `Connection refused` means packets reached the host OS, which actively rejected the port.

## 13. Limitations
- Single-AZ, HTTP-only (no TLS/ALB), reconstructed scripts without live AWS account execution in this repository.

## 14. Cleanup
See [docs/cost-management.md](docs/cost-management.md) for the exact teardown order (terminate EC2 → delete Security Group → detach/delete IGW → delete Subnet → delete VPC).

## 15. Repository Structure
```text
aws-ec2-networking-lab/
├── docs/
│   ├── architecture.md
│   ├── networking.md
│   ├── troubleshooting.md
│   └── cost-management.md
├── scripts/
│   ├── install-apache.sh
│   ├── validate-http.sh
│   └── diagnose-connectivity.ps1
├── evidence/
│   └── README.md
├── .gitignore
├── LICENSE
└── README.md
```
