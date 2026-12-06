<div align="center">

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:0A1120,50:00D2FF,100:A78BFA&height=180&section=header&text=Azure%20Multi-Region%20Landing%20Zone&fontSize=36&fontColor=FFFFFF&fontAlignY=40&desc=India%20%26%20USA%203-Tier%20Enterprise%20Terraform%20IaC&descSize=16&descAlignY=62&animation=twinkling&font=Outfit" width="100%" alt="Azure Multi-Region Landing Zone Header" />

[![Terraform](https://img.shields.io/badge/Terraform-%3E%3D1.6.0-7B42BC?style=for-the-badge&logo=terraform&logoColor=white)](https://www.terraform.io/)
[![Azure](https://img.shields.io/badge/Microsoft_Azure-India_%26_USA-0078D4?style=for-the-badge&logo=microsoftazure&logoColor=white)](https://azure.microsoft.com/)
[![Security](https://img.shields.io/badge/Zero_Trust-WAF_%2B_Firewall_%2B_Bastion-10B981?style=for-the-badge)](README.md)
[![License: MIT](https://img.shields.io/badge/License-MIT-F59E0B?style=for-the-badge)](LICENSE)

</div>

---

> **Enterprise-grade Modular Terraform IaC** implementing a **Multi-Region (India & USA) 3-Tier Azure Landing Zone** with global edge routing via **Azure Front Door**, regional **Application Gateway (WAF)**, **Azure Firewall**, **VPN Gateway**, **NSG-segmented subnets**, **Internal Load Balancers**, **Azure Bastion**, **Azure Key Vault**, and **Azure Policy** governance.

---

## ✨ Key Architectural Highlights

<table width="100%">
  <tr>
    <td width="50%" valign="top">
      <h4>🌐 Global Edge & Regional Ingress</h4>
      <p><b>Azure Front Door</b> distributes global user traffic across <b>India</b> and <b>USA</b> regions, protected by regional <b>Application Gateways with WAF</b>.</p>
    </td>
    <td width="50%" valign="top">
      <h4>🧱 3-Tier Subnet Segmentation</h4>
      <p>Dedicated <b>Frontend</b>, <b>Backend</b>, <b>Database</b>, and <b>Bastion</b> subnets per region, each enforced by <b>Network Security Groups (NSGs)</b>.</p>
    </td>
  </tr>
  <tr>
    <td width="50%" valign="top">
      <h4>🛡️ Defense-in-Depth Perimeter</h4>
      <p><b>Azure Firewall</b>, <b>VPN Gateway</b>, and <b>Internal Load Balancers (ILB)</b> isolate east-west and north-south traffic.</p>
    </td>
    <td width="50%" valign="top">
      <h4>🔑 Zero-Trust Admin & Governance</h4>
      <p><b>Azure Bastion</b> for passwordless/keyless VM access, <b>Azure Key Vault</b> for secrets, and <b>Azure Policy</b> for compliance guardrails.</p>
    </td>
  </tr>
</table>

---

## 🗺️ Architecture Overview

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

---

## 📊 Regional Network & Subnet Matrix

| Region | VNet CIDR | Frontend Subnet | Backend Subnet | Database Subnet | Bastion Subnet |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **India (`centralindia`)** | `10.10.0.0/16` | `10.10.1.0/24` | `10.10.2.0/24` | `10.10.3.0/24` | `10.10.4.0/26` |
| **USA (`eastus`)** | `10.20.0.0/16` | `10.20.1.0/24` | `10.20.2.0/24` | `10.20.3.0/24` | `10.20.4.0/26` |

---

## 📁 Repository Structure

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

---

## 🚀 Quick Start

```bash
cd environments/prod
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan -out=tfplan
terraform apply tfplan
```

<img src="https://capsule-render.vercel.app/api?type=waving&color=0:A78BFA,50:00D2FF,100:0A1120&height=100&section=footer" width="100%" alt="Footer" />
