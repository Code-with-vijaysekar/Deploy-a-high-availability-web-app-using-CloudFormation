Udagram AWS Project 

Project Overview

This project implements the Udagram web application on AWS using best practices for security, scalability, and automation.

Key AWS Services Used:

VPC & Subnets – Public subnets for Load Balancer, Private subnets for Auto Scaling instances
EC2 Auto Scaling Group (ASG) – Launches web servers with Launch Template
Elastic Load Balancer (ALB) – Routes traffic to EC2 instances
S3 Bucket – Hosts static HTML content
IAM Role & Security Groups – Follow least privilege principle

Infrastructure

Auto Scaling Instances: Private subnets, min=2, max=4, desired=2
Load Balancer: Internet-facing, listener on port 80
Target Group: Health check on port 80, protocol HTTP
Launch Template: t2.micro (or better), 10GB disk, pulls HTML from S3

Deployment Instructions

1. Prerequisites

* AWS CLI installed and configured with appropriate credentials
* Existing Key Pair in your AWS account (for EC2 SSH access)

2. Deploy Infrastructure

Run the create script:

```bash
chmod +x create.sh
./create.sh
```

* This will deploy the network stack, then the Udagram application stack

3. Delete Infrastructure

Run the delete script:

```bash
chmod +x delete.sh
./delete.sh
```

* This deletes both stacks safely in the correct order

Accessing the Application

After deployment, the **Load Balancer URL** will be outputted by CloudFormation.

Example:

```
http://<LoadBalancerDNSName>
```

* Open in a browser to see the page:

```
"It works! Udagram Application"
```

Notes

* All EC2 instances are launched in private subnets for security
* The Launch Template ensures each instance pulls static content from S3
* Scripts automate full creation and deletion of all resources
* Optional: Bastion host can be added for SSH access to private instances

---
Screenshots / Evidence

* CloudFormation stack outputs
* Load Balancer URL working page
* S3 bucket content

---

This README should go alongside:

* `network.yaml`
* `udagram.yaml`
* `create.sh`
* `delete.sh`


