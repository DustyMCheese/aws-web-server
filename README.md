# aws-web-server

## Overview

This is a Terraform configuration that sets up an EC2 server that leads to Nginx. The configuration specifies the security group for port 80, allowing traffic from any IP address to reach port 80 and enabling traffic to be sent to any IP address. The configuration is built for the region us-east-2 and uses the most recent amzn2-ami-amd-hvm-2.0.\*-x86_64-gp2 AMI. An output providing the public IP of the server is provided.

## Pre-requisites

- Terraform v1.17.3+

## Installation and Setup

1. Clone the repository

   `git clone https://github.com/DustyMCheese/aws-web-server.git`

2. Configure AWS Credentials

   `aws configure`

3. Enter AWS Access Key ID, AWS Secret Access Key, default region name and default output format

## Starting the Server

1. Initialize the terraform configuration:

   `terraform init`

2. Check the terraform configuration plan:

   `terraform plan`

3. Apply the terraform configuration plan:

   `terraform apply`

## Opening the Server

The output of the configuration provides the public IP of the server. This public IP can be pasted into the browser to open the Nginx welcome page.

## Closing the Server

To close the server run:

`terraform destroy`
