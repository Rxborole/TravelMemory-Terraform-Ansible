# TravelMemory — MERN Application Deployment with Terraform & Ansible

## 📌 Project Overview

This project demonstrates the deployment of the **TravelMemory MERN application** on AWS using **Terraform for infrastructure provisioning** and **Ansible for configuration management and application deployment**.

The solution uses a dedicated AWS EC2 instance as the **Terraform and Ansible Control Node**, while the application is deployed on a separate Web EC2 instance and MongoDB is isolated in a private subnet.

The assignment requires AWS infrastructure provisioning with Terraform followed by Ansible-based configuration, MongoDB deployment, application deployment, environment configuration, and security hardening.

---

# 🏗️ Architecture

```text
                              ┌──────────────────────┐
                              │      Developer       │
                              │      MacBook         │
                              └──────────┬───────────┘
                                         │
                                    SSH / Git
                                         │
                                         ▼
                     ┌──────────────────────────────────────┐
                     │         CONTROL EC2 INSTANCE         │
                     │                                      │
                     │  Ubuntu 24.04                        │
                     │  Terraform                           │
                     │  Ansible                             │
                     │  AWS CLI                             │
                     │  Git                                 │
                     │                                      │
                     │  Public IP: <CONTROL_PUBLIC_IP>      │
                     └───────────────────┬──────────────────┘
                                         │
                              SSH / Ansible
                                         │
                                         ▼
        ┌─────────────────────────────────────────────────────────────────┐
        │                         AWS VPC                                 │
        │                    CIDR: 10.0.0.0/16                            │
        │                                                                 │
        │   ┌────────────────────────┐        ┌────────────────────────┐  │
        │   │     PUBLIC SUBNET      │        │    PRIVATE SUBNET      │  │
        │   │     10.0.1.0/24        │        │     10.0.2.0/24        │  │
        │   │                        │        │                        │  │
        │   │   ┌────────────────┐   │        │   ┌────────────────┐   │  │
        │   │   │    WEB EC2     │   │        │   │  MongoDB EC2   │   │  │
        │   │   │                │   │        │   │                │   │  │
        │   │   │ Node.js        │   │        │   │ MongoDB 8.0    │   │  │
        │   │   │ npm            │   │        │   │                │   │  │
        │   │   │ PM2            │   │        │   │ Private IP     │   │  │
        │   │   │ Nginx          │   │        │   │ 10.0.2.x       │   │  │
        │   │   │ React Frontend  │   │        │   │ No Public IP   │   │  │
        │   │   │ Express Backend│   │        │   │                │   │  │
        │   │   │                │   │        │   └────────────────┘   │  │
        │   │   │ Public IP      │   │        │            ▲           │  │
        │   │   │ 13.x.x.x       │   │        │            │           │  │
        │   │   └────────────────┘   │        │        TCP 27017        │  │
        │   │                        │        │            │           │  │
        │   └───────────┬────────────┘        └────────────┼───────────┘  │
        │               │                                  │              │
        │               │                                  │              │
        │          Internet Gateway                    NAT Gateway        │
        │               │                                  │              │
        └───────────────┼──────────────────────────────────┼──────────────┘
                        │                                  │
                        ▼                                  ▼
                    Internet                         Internet Access
```

---

# 🔄 Deployment Flow

```text
Developer MacBook
        │
        ▼
   Control EC2
        │
        ├── Terraform
        │     │
        │     ├── VPC
        │     ├── Public Subnet
        │     ├── Private Subnet
        │     ├── Internet Gateway
        │     ├── NAT Gateway
        │     ├── Route Tables
        │     ├── Security Groups
        │     ├── IAM Role
        │     ├── Web EC2
        │     └── MongoDB EC2
        │
        └── Ansible
              │
              ├── Configure Web EC2
              │     ├── Git
              │     ├── Node.js
              │     ├── npm
              │     ├── PM2
              │     ├── Nginx
              │     └── TravelMemory
              │
              └── Configure MongoDB EC2
                    ├── MongoDB 8.0
                    ├── Database
                    ├── Application User
                    ├── Authentication
                    └── Private Network Access
```

---

# ☁️ AWS Infrastructure

## VPC

```text
VPC CIDR: 10.0.0.0/16
```

## Subnets

| Subnet         | CIDR          | Purpose                |
| -------------- | ------------- | ---------------------- |
| Public Subnet  | `10.0.1.0/24` | Web/Application Server |
| Private Subnet | `10.0.2.0/24` | MongoDB Database       |

## Internet Connectivity

### Public Subnet

```text
Web EC2
   ↓
Public Route Table
   ↓
Internet Gateway
   ↓
Internet
```

### Private Subnet

```text
MongoDB EC2
   ↓
Private Route Table
   ↓
NAT Gateway
   ↓
Internet Gateway
   ↓
Internet
```

The MongoDB server does not have a public IP.

---

# 🔐 Security Design

## Web Security Group

The Web security group allows:

```text
22   → SSH from administrator/Control EC2
80   → HTTP
443  → HTTPS
```

## MongoDB Security Group

The MongoDB security group allows:

```text
22     → Web Security Group
27017  → Web Security Group
```

MongoDB is therefore not exposed directly to the Internet.

### Security Flow

```text
Internet
   │
   ├── HTTP/HTTPS ───────► Web EC2
   │
   └── MongoDB 27017 ───X──► MongoDB EC2

Web EC2 ───── TCP 27017 ─────► MongoDB EC2
```

---

# 🛠️ Technologies Used

```text
Cloud:
AWS

Infrastructure as Code:
Terraform

Configuration Management:
Ansible

Operating System:
Ubuntu 24.04

Application:
MERN Stack

Frontend:
React

Backend:
Node.js / Express

Database:
MongoDB 8.0

Web Server:
Nginx

Process Manager:
PM2

Version Control:
Git / GitHub

Security:
AWS Security Groups
IAM
Ansible Vault
SSH Keys
```

---

# 📁 Project Structure

```text
TravelMemory/
│
├── terraform/
│   ├── versions.tf
│   ├── provider.tf
│   ├── variables.tf
│   ├── terraform.tfvars.example
│   ├── vpc.tf
│   ├── subnet.tf
│   ├── igw.tf
│   ├── nat.tf
│   ├── route.tf
│   ├── security.tf
│   ├── iam.tf
│   ├── ec2.tf
│   └── outputs.tf
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory
│   ├── site.yml
│   ├── mongodb.yml
│   ├── web.yml
│   └── group_vars/
│       └── all.yml
│
├── app/
│   └── TravelMemory/
│       ├── backend/
│       └── frontend/
│
├── .gitignore
└── README.md
```

---

# 🚀 Terraform Deployment

Terraform is executed from the Control EC2.

## Initialize Terraform

```bash
cd ~/TravelMemory/terraform

terraform init
```

## Format

```bash
terraform fmt
```

## Validate

```bash
terraform validate
```

## Plan

```bash
terraform plan
```

## Apply

```bash
terraform apply
```

Enter:

```text
yes
```

## View Outputs

```bash
terraform output
```

Example:

```text
vpc_id           = "vpc-xxxxxxxx"
web_private_ip   = "10.0.1.x"
web_public_ip    = "13.x.x.x"
mongo_private_ip = "10.0.2.x"
```

## Destroy Infrastructure

When the assignment is complete:

```bash
terraform destroy
```

This is especially important because resources such as NAT Gateway can incur AWS charges.

---

# ⚙️ Ansible Configuration

Ansible is executed from the Control EC2.

## Test connectivity

```bash
cd ~/TravelMemory/ansible
ansible all -m ping
```

Expected:

```text
web-server   | SUCCESS => "ping": "pong"
mongo-server | SUCCESS => "ping": "pong"
```

---

# 🗄️ MongoDB Configuration

MongoDB is deployed through:

```text
ansible/mongodb.yml
```

The playbook performs:

```text
Install MongoDB
       ↓
Configure MongoDB repository
       ↓
Install MongoDB packages
       ↓
Configure bind IP
       ↓
Enable service
       ↓
Start service
       ↓
Create application database
       ↓
Create application user
       ↓
Enable authorization
```

Database:

```text
travelmemory
```

Application user:

```text
travelmemory_app
```

Role:

```text
readWrite
```

MongoDB listens on:

```text
10.0.2.x:27017
```

---

# 🔑 Ansible Vault

Sensitive MongoDB credentials are stored using Ansible Vault.

Example encrypted file:

```text
ansible/group_vars/all.yml
```

Create it with:

```bash
ansible-vault create group_vars/all.yml
```

Run playbooks using:

```bash
ansible-playbook mongodb.yml --ask-vault-pass
```

Secrets are excluded from Git using `.gitignore`.

---

# 🌐 Web Server Configuration

The Web server is configured through:

```text
ansible/web.yml
```

The playbook installs:

```text
Git
Node.js 20
npm
PM2
Nginx
```

Then:

```text
Clone TravelMemory
       ↓
Install backend dependencies
       ↓
Configure backend .env
       ↓
Configure MONGO_URI
       ↓
Install frontend dependencies
       ↓
Build React application
       ↓
Configure Nginx
       ↓
Start backend with PM2
```

---

# 🔗 Application Connection

The backend connects to MongoDB through:

```text
MONGO_URI
```

Conceptually:

```text
mongodb://travelmemory_app:<PASSWORD>@10.0.2.x:27017/travelmemory?authSource=travelmemory
```

The password is stored in Ansible Vault and is not committed to GitHub.

---

# 🔁 Nginx Request Flow

```text
Browser
   │
   │ HTTP :80
   ▼
Nginx
   │
   ├── /
   │    ↓
   │ React Frontend
   │
   └── /api/
        ↓
      Node.js
        ↓
     MongoDB
```

---

# 📦 PM2

PM2 is used to keep the Node.js backend running.

Check status:

```bash
pm2 status
```

Example:

```text
travelmemory-backend    online
```

Save processes:

```bash
pm2 save
```

---

# 🧪 Verification

## Terraform

```bash
terraform validate
terraform plan
terraform output
```

## Ansible

```bash
ansible all -m ping
```

## MongoDB

```bash
ansible mongo -m shell -a 'systemctl is-active mongod' --ask-vault-pass
```

Expected:

```text
active
```

Check port:

```bash
ansible mongo -m shell -a 'ss -lntp | grep 27017' --ask-vault-pass
```

Verify Web → MongoDB:

```bash
ansible web -m shell -a 'nc -zv 10.0.2.x 27017'
```

Expected:

```text
Connection ... 27017 ... succeeded
```

## Web

```bash
ansible web -m shell -a 'node --version'
ansible web -m shell -a 'npm --version'
ansible web -m shell -a 'pm2 status'
```

## Nginx

```bash
ansible web -m shell -a 'sudo nginx -t'
```

Expected:

```text
syntax is ok
test is successful
```

---

# 🌍 Application Access

After deployment, open:

```text
http://<WEB_PUBLIC_IP>
```

Example:

```text
http://13.x.x.x
```

The expected flow is:

```text
Browser
   ↓
Nginx
   ↓
React Frontend
   ↓
Node.js Backend
   ↓
MongoDB
```

---

# 📸 Evidence / Screenshots

Recommended screenshots for submission:

1. Terraform plan
2. Terraform apply success
3. Terraform output
4. AWS VPC
5. Public and private subnets
6. Internet Gateway
7. NAT Gateway
8. Route tables
9. EC2 instances
10. Web Security Group
11. MongoDB Security Group
12. Ansible `ansible all -m ping`
13. MongoDB playbook success
14. MongoDB service and port verification
15. MongoDB application user
16. Web playbook success
17. PM2 status
18. Nginx validation
19. Working TravelMemory application
20. GitHub repository

The assignment specifically calls for evidence of the Terraform infrastructure, Ansible configuration/deployment, security hardening, and a working application.

---

# 🔒 Security Best Practices

Implemented security controls include:

* MongoDB placed in a private subnet
* MongoDB has no public IP
* MongoDB port `27017` restricted to the Web security group
* SSH restricted by source
* SSH key authentication
* MongoDB authentication enabled
* Dedicated MongoDB application user
* Ansible Vault for credentials
* Terraform state and secret files excluded from Git
* Root login/password-based SSH should remain disabled where applicable

---

# 🧹 Cleanup

After completing the assignment:

```bash
cd ~/TravelMemory/terraform
terraform destroy
```

Verify the AWS Console no longer contains the Terraform-created infrastructure.

Keep the Control EC2 only if you still need it for the assignment/report; otherwise terminate it as well.

---

# 📚 Key Interview Explanation

### Why Terraform?

Terraform was used to provision AWS infrastructure consistently and reproducibly.

### Why Ansible?

Ansible was used to configure the EC2 instances and deploy the application after the infrastructure was created.

### Why a private subnet for MongoDB?

MongoDB should not be directly reachable from the Internet. Only the application/Web tier should communicate with the database.

### Why NAT Gateway?

The private MongoDB server can initiate outbound connections for package installation and updates without receiving direct inbound Internet traffic.

### Why Security Groups?

Security Groups provide instance-level network access control. MongoDB access is restricted to the Web security group.

### Why Ansible Vault?

Database credentials are sensitive and should not be stored in plaintext or committed to GitHub.

### Why PM2?

PM2 keeps the Node.js application running and supports process persistence after SSH sessions end.

### Why Nginx?

Nginx acts as the public-facing web server and reverse proxy in front of the Node.js backend.

---

# ✅ Final Result

The completed solution provides:

```text
Terraform
   ↓
AWS Infrastructure
   ↓
Secure Network
   ↓
Ansible
   ↓
MongoDB Configuration
   ↓
Web Server Configuration
   ↓
TravelMemory Deployment
   ↓
Nginx + PM2
   ↓
Working MERN Application
```

## Repository

GitHub:

https://github.com/Rxborole/TravelMemory-Terraform-Ansible.git

## Project Status

```text
Terraform Infrastructure      ✅
AWS VPC                       ✅
Public/Private Subnets        ✅
Internet Gateway              ✅
NAT Gateway                   ✅
Route Tables                  ✅
Security Groups               ✅
IAM                           ✅
Web EC2                       ✅
MongoDB EC2                   ✅
Ansible Configuration         ✅
MongoDB Deployment            ✅
MongoDB Authentication        ✅
Application User              ✅
Node.js / npm                 ✅
PM2                           ✅
Nginx                         ✅
TravelMemory Deployment       ✅
GitHub                        ✅
```

---

## Author

**Rupesh Borole**

DevOps Engineer | AWS | Terraform | Ansible | Docker | Kubernetes | CI/CD
