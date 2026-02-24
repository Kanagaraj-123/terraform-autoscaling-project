erraform Auto Scaling Infrastructure on AWS
📌 Project Overview

This project provisions a highly available and scalable infrastructure on AWS using Infrastructure as Code (IaC) with Terraform.

The architecture includes:

VPC

Public Subnets

Application Load Balancer (ALB)

Launch Template

Auto Scaling Group (ASG)

CPU-based Auto Scaling Policy

Remote Backend (S3)

State Locking (DynamoDB)

This project demonstrates production-style Terraform implementation with remote state management.

🏗 Architecture Components
1️⃣ VPC

Custom VPC with public subnets across multiple Availability Zones for high availability.

2️⃣ Application Load Balancer (ALB)

Distributes incoming HTTP traffic across EC2 instances.

3️⃣ Launch Template

Defines EC2 configuration including:

Amazon Linux AMI

Instance type (Free-tier eligible)

Security groups

User data script

4️⃣ Auto Scaling Group (ASG)

Minimum instances: 1

Desired capacity: 1

Maximum instances: 2 (or configured value)

Automatically replaces unhealthy instances

5️⃣ CPU-Based Auto Scaling Policy

Target tracking policy:

Scales out when CPU > 50%

Scales in when CPU decreases

🗂 Remote Backend Configuration

Terraform state is stored remotely using:

S3 Bucket → Stores terraform.tfstate

DynamoDB Table → Provides state locking

S3 Versioning enabled for recovery

This prevents:

State conflicts

Concurrent modifications

State corruption

📂 Project Structure
terraform-autoscaling-project/
│
├── backend.tf
├── main.tf
├── variables.tf
├── outputs.tf
├── terraform.tfvars
├── .gitignore
└── README.md
⚙️ Technologies Used

Terraform

AWS EC2

AWS Auto Scaling

AWS Application Load Balancer

AWS S3

AWS DynamoDB

AWS CloudWatch

🚀 How to Deploy
1️⃣ Initialize Terraform
terraform init
2️⃣ Review Execution Plan
terraform plan
3️⃣ Apply Configuration
terraform apply
🔥 How Auto Scaling Was Tested

SSH into EC2 instance

Install stress tool

Generate CPU load

Observed ASG launching new instance

Verified scaling activity in AWS Console

🧹 Destroy Infrastructure
terraform destroy
🧠 Key Concepts Demonstrated

Infrastructure as Code (IaC)

Remote state management

State locking mechanism

High availability architecture

Horizontal scaling

Load balancing

Automated infrastructure provisioning

🎯 Interview Explanation Summary

This project provisions a scalable AWS infrastructure using Terraform. It includes an Application Load Balancer and an Auto Scaling Group with CPU-based scaling policies. Terraform remote backend is configured using S3 for state storage and DynamoDB for state locking to enable safe team collaboration and prevent concurrent modifications.

👨‍💻 Author

Kanagaraj Rk
DevOps / Cloud Enthusiast
