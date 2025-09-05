# AWS EC2 Instance using Terraform

This project uses Terraform to provision an AWS EC2 instance in the `ap-south-1` (Mumbai) region.

## Prerequisites

Before you begin, make sure you have the following:

- [Terraform](https://www.terraform.io/downloads.html) installed
- An AWS account
- AWS credentials configured (via `~/.aws/credentials` or environment variables)

## What This Code Does

- Uses the AWS provider
- Launches a `t2.micro` EC2 instance
- Uses the AMI: `ami-02d26659fd82cf299` (make sure this AMI is valid in your region)
- Deploys the instance in the subnet: `subnet-0e5a21d1479bfeac4`
- Tags the instance as `bilal-server`

## How to Use

1. **Clone the repository** (if applicable) or copy the files to your project directory.

2. **Initialize Terraform:**


terraform init
#Preview the execution plan:

terraform plan

#Apply the changes to create the EC2 instance:

terraform apply

Confirm with yes when prompted.

#To destroy the resources when done:

terraform destroy

Make sure the subnet_id exists and is available in your AWS account and VPC.

The AMI ID (ami-02d26659fd82cf299) must be valid in the specified region.
