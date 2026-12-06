# Azure Multi-Region 3-Tier Landing Zone (India & USA)

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6.0-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-Multi--Region-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg?style=for-the-badge)](LICENSE)

Modular Terraform Infrastructure-as-Code (IaC) implementing an enterprise-grade **Multi-Region (India & USA) 3-Tier Azure Landing Zone** with global edge routing via **Azure Front Door**, regional **Application Gateway (WAF)**, **Azure Firewall**, **VPN Gateway**, **NSG-segmented subnets**, **Internal Load Balancers**, **Azure Bastion**, **Azure Key Vault**, and **Azure Policy** governance.

## Architecture Overview

```mermaid
graph TD
    Users["Users (Global)"] --> AFD["Azure Front Door"]
    AFD --> AppGW_IN["App Gateway + WAF (India)"]
    AFD --> AppGW_US["App Gateway + WAF (USA)"]

    subgraph India_Region["India Region VNet"]
        AppGW_IN --> FE_IN["Frontend Subnet (NSG) - 2x Frontend VMs"]
        FE_IN --> ILB_IN["Internal Load Balancer"]
        ILB_IN --> BE_IN["Backend Subnet (NSG) - 2x Backend VMs"]
        BE_IN --> DB_IN["Database Subnet (NSG) - Database VM"]
        Bastion_IN["Bastion Subnet - Azure Bastion"] -.-> BE_IN
        Bastion_IN -.-> DB_IN
        FW_IN["Azure Firewall & VPN Gateway"]
        KV_IN["Azure Key Vault & Storage Account"]
    end

    subgraph USA_Region["USA Region VNet"]
        AppGW_US --> FE_US["Frontend Subnet (NSG) - 2x Frontend VMs"]
        FE_US --> ILB_US["Internal Load Balancer"]
        ILB_US --> BE_US["Backend Subnet (NSG) - 2x Backend VMs"]
        BE_US --> DB_US["Database Subnet (NSG) - Database VM"]
        Bastion_US["Bastion Subnet - Azure Bastion"] -.-> DB_US
        FW_US["Azure Firewall"]
        KV_US["Azure Key Vault"]
    end
```

## Repository Structure

```text
azure-multiregion-landing-zone/
├── modules/
│   ├── network/          # VNet, 4 Subnets, NSGs, Internal Load Balancer
│   ├── edge-security/    # Azure Front Door, App Gateway (WAF), Firewall, VPN Gateway
│   ├── compute/          # Frontend VMs, Backend VMs, Database VM, Azure Bastion
│   └── governance/       # Azure Policy, Key Vault, Storage Account
├── environments/
│   ├── dev/              # Development environment
│   ├── uat/              # UAT environment
│   └── prod/             # Production multi-region environment
├── .gitignore
├── LICENSE
└── README.md
```

## Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```
