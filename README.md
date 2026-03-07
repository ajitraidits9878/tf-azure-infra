# Enterprise Azure Infrastructure (Terraform)

This repository contains a comprehensive, production-grade Infrastructure as Code (IaC) implementation for deploying an enterprise digital integration platform on Microsoft Azure. It uses **Terraform** to provision a resilient, secure, and scalable cloud architecture.

## 🚀 Architecture Overview

This project provisions a microservices-ready infrastructure using modern Azure PaaS and Serverless components:

- **Compute**: Azure Function Apps and Azure Container Apps
- **Data & Storage**: Azure Database for PostgreSQL (Flexible Server) and Azure Storage Accounts
- **Messaging**: Azure Service Bus (Topics & Queues)
- **Security & Governance**: Azure Key Vault, Managed Identities, Role-Based Access Control (RBAC), and GitHub Actions OIDC integration
- **Core Infrastructure**: Azure Container Registry (ACR), Virtual Networks (VNet) with Private Endpoints
- **Observability**: Azure Log Analytics and Application Insights for centralized logging and distributed tracing

## 🏗️ Repository Structure

This project follows a highly modular, multi-tier Terraform structure, adhering to DRY principles:

- `modules/` - Reusable, isolated, and tested Terraform modules for individual Azure resources (e.g., PostgreSQL, Service Bus, Key Vault).
- `composition/` - Higher-level architectural patterns composed of multiple underlying modules, grouped by domain (`compute`, `data`, `messaging`, `monitoring`).
- `main.tf` (Root) - Entry point orchestrating the `composition` layers to deploy the complete environment.

## 🛡️ Security & Best Practices Implemented

- **OIDC Federation**: GitHub Actions uses passwordless OIDC authentication to interact with Azure resources (ACR push/pull).
- **Least Privilege**: Resources use System-Assigned and User-Assigned Managed Identities. Explicit RBAC assignments restrict access.
- **Secret Management**: Passwords (like PostgreSQL admin) are automatically generated and securely stored in Key Vault. State files do not contain exposed plain-text secrets.
- **Network Isolation**: Support for Private Endpoints and VNet integration for sensitive services.
- **Resource Governance**: Azure Resource Locks are applied to prevent accidental deletion, combined with strict tagging standards.

## 🛠️ Usage

### Prerequisites
- [Terraform](https://www.terraform.io/downloads.html) >= 1.5.0
- Azure CLI authenticated to your subscription

### Deployment
1. Copy the example configuration:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```
2. Update `terraform.tfvars` with your subscription details and environment specifics.
3. Initialize the Terraform workspace:
   ```bash
   terraform init
   ```
4. Review the deployment plan:
   ```bash
   terraform plan -out=tfplan
   ```
5. Apply the infrastructure:
   ```bash
   terraform apply tfplan
   ```

## 🤝 Contributing
Contributions, issues, and feature requests are welcome. Feel free to check the issues page.