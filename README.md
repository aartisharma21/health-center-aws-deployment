# Health Center – AWS Infrastructure Provisioning & Automated Website Deployment

## Project Overview

This project demonstrates end-to-end infrastructure provisioning and automated website deployment using **AWS, Terraform, and Ansible**.

A static Health Center website is hosted on an Amazon EC2 instance running Amazon Linux 2023. Terraform provisions the AWS infrastructure, while Ansible automates Nginx installation and website deployment.

The project uses an Amazon S3 backend for secure Terraform state storage.

## Architecture

```text
              CentOS Stream 9
              (Vagrant VM)
                    |
             Terraform + AWS CLI
                    |
                    v
             AWS Infrastructure
                    |
              Custom VPC
              10.0.0.0/16
                    |
             Public Subnet
              10.0.1.0/24
                    |
             Internet Gateway
                    |
              Route Table
                    |
              Security Group
                    |
              Amazon EC2
             Amazon Linux 2023
                    |
                  Nginx
                    |
           Health Center Website
```

Terraform state is stored separately in an Amazon S3 bucket with encryption, versioning, and native state locking.

## Technologies Used

| Technology | Purpose |
|---|---|
| AWS | Cloud infrastructure |
| Terraform | Infrastructure as Code |
| Ansible | Configuration management and deployment |
| Amazon EC2 | Website hosting |
| Amazon VPC | Network isolation |
| Amazon S3 | Remote Terraform state |
| Nginx | Web server |
| Linux / CentOS Stream 9 | Control node |
| Vagrant | Local virtual machine environment |

## AWS Resources Created

| Resource | Configuration |
|---|---|
| VPC | 10.0.0.0/16 |
| Public Subnet | 10.0.1.0/24 |
| Internet Gateway | Internet connectivity |
| Route Table | Default route to Internet Gateway |
| Security Group | SSH restricted to administrator IP; HTTP open to internet |
| EC2 Instance | t3.micro, Amazon Linux 2023 |
| S3 Bucket | Remote Terraform state storage |

AWS region: `ap-south-1` (Mumbai).

## Project Structure

```text
health-center-aws-deployment/
│
├── ansible/
│   ├── ansible.cfg
│   ├── inventory/
│   │   └── hosts.example
│   ├── playbooks/
│   │   └── deploy.yml
│   └── roles/
│       └── webserver/
│           ├── tasks/
│           │   └── main.yml
│           ├── handlers/
│           │   └── main.yml
│           └── files/
│
├── terraform/
│   ├── bootstrap/
│   ├── backend.tf
│   ├── provider.tf
│   ├── versions.tf
│   ├── variables.tf
│   ├── terraform.tfvars.example
│   ├── vpc.tf
│   ├── subnet.tf
│   ├── internet-gateway.tf
│   ├── route-table.tf
│   ├── security-group.tf
│   ├── ec2.tf
│   └── outputs.tf
│
├── website/
│   └── 2098_health/
│
├── docs/
├── .gitignore
└── README.md
```

## Prerequisites

Before starting, make sure you have:

- An AWS account.
- AWS CLI configured with an IAM identity that has the required permissions.
- Terraform installed.
- Ansible installed.
- An SSH key pair available locally and imported into the selected AWS region.
- A CentOS Stream 9 or compatible Linux control node.

## Deployment Steps

### 1. Configure AWS CLI

Configure AWS credentials using your preferred secure authentication method.

Verify access:

```bash
aws sts get-caller-identity
```

### 2. Create the S3 Backend

Navigate to the bootstrap directory:

```bash
cd terraform/bootstrap
```

Initialize and create the S3 bucket:

```bash
terraform init
terraform plan
terraform apply
```

The bucket is configured with:

- Versioning enabled.
- Server-side encryption.
- Public access blocked.

### 3. Configure Terraform Variables

Navigate to the main Terraform directory:

```bash
cd ../
```

Create your local variables file:

```bash
cp terraform.tfvars.example terraform.tfvars
```

Update the values as required.

### 4. Provision AWS Infrastructure

Initialize Terraform:

```bash
terraform init
```

Review the infrastructure plan:

```bash
terraform plan
```

Create the AWS infrastructure:

```bash
terraform apply
```

Retrieve the EC2 public IP:

```bash
terraform output -raw ec2_public_ip
```

### 5. Configure Ansible Inventory

Navigate to the Ansible directory:

```bash
cd ../ansible
```

Create your local inventory:

```bash
cp inventory/hosts.example inventory/hosts
```

Alternatively, populate the inventory automatically using Terraform output:

```bash
EC2_IP=$(terraform -chdir=../terraform output -raw ec2_public_ip)

printf "[webservers]\nhealth-center-server ansible_host=%s\n" "$EC2_IP" > inventory/hosts
```

Make sure the SSH private key path in `ansible.cfg` is correct for your environment.

### 6. Verify Ansible Connectivity

```bash
ansible all -m ping
```

### 7. Deploy the Website

Run the Ansible playbook:

```bash
ansible-playbook playbooks/deploy.yml
```

Ansible performs the following tasks:

1. Installs Nginx.
2. Starts and enables the Nginx service.
3. Copies website files to the Nginx document root.
4. Configures file ownership and permissions.

### 8. Verify Website Deployment

Open the EC2 public IP in your browser:

```text
http://YOUR_ECi_PUBLIC_IP
```

The Health Center website should be accessible.

## Security Considerations

- SSH access is restricted to the administrator's public IP.
- HTTP traffic is allowed from the internet so visitors can access the website.
- Terraform state is stored in an encrypted, versioned S3 bucket.
- Native S3 state locking is enabled.
- Private SSH keys, AWS credentials, Terraform state files, and local variable files are excluded from Git using `.gitignore`.

**Important:** HTTP is used for this learning project. HTTPS with an SSL/TLS certificate is a planned improvement.

## Key Learning Outcomes

- Understanding AWS VPC, subnets, route tables, and Internet Gateways.
- Provisioning cloud infrastructure using Terraform.
- Managing remote Terraform state using Amazon S3.
- Configuring EC2 instances and security groups.
- Understanding Ansible inventory, playbooks, roles, and tasks.
- Automating Nginx installation and website deployment.
- Integrating Terraform outputs with Ansible.
- Validating repeatable and idempotent deployments.

## Future Improvements

- Configure HTTPS using an SSL/TLS certificate.
- Add private subnets and a more advanced network architecture.
- Introduce monitoring and logging.


## Author

**AWS | Terraform | Ansible | Linux | Nginx**

A hands-on cloud automation project built from scratch to understand infrastructure provisioning and configuration management.
