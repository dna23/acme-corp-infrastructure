# 🏢 Acme Corp - Core Infrastructure

Welcome to the core Infrastructure-as-Code (IaC) repository for Acme Corp. This repository manages our production AWS environment using Terraform.

> **🔪 SCALPEL DEMO NOTICE:** 
> This is a public demonstration repository for **[Scalpel](https://usescalpel.com)**, the autonomous Cloud FinOps agent. 
> 
> The Terraform files in this repository contain deliberately over-provisioned and wasteful AWS resources (e.g., legacy instance types, unoptimized storage). 
> 
> **To see Scalpel in action:** Click on the **[Pull Requests](../../pulls)** tab above to see how our deterministic AI agent autonomously audits this state, rewrites the HCL code to eliminate waste, and mathematically verifies the blast radius.

---

## 🏗️ Architecture Overview
This repository provisions the following stateful and stateless resources:
* **Compute:** API Servers (EC2)
* **Storage:** High-performance caching volumes (EBS)
* **Databases:** Primary relational databases (RDS Postgres)

## 🔒 Deployment & CI/CD
* **DO NOT** manually apply these configurations from your local machine.
* All infrastructure changes must be submitted via Pull Request and pass the Scalpel Zero-Blast-Radius check before merging.
