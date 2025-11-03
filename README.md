# Lab 7B – Terraform Loops (count & for_each)

### 🎯 Objective
This lab demonstrates the use of **Terraform loops** (`count` and `for_each`) to dynamically create and manage multiple AWS EC2 instances efficiently.

---

### 🧩 Steps Performed
1. **Terraform Configuration Setup**
   - Defined AWS provider with region `us-east-1`.
   - Used `count` to create 3 identical EC2 instances.
   - Used `for_each` to assign unique configurations dynamically.

2. **Terraform Initialization and Deployment**
   ```bash
   terraform init
   terraform plan
   terraform apply -auto-approve
