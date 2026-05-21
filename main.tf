terraform {
    required_providers {
        aws = {
            source = "hashicorp/aws"
            version = "~> 5.0"
        }
    }
}

provider "aws" {
    region = "ap-south-1"
}

locals {
    environment = "dev"
    project ="rajnish-project"
    common_tags = {
        Environment = local.environment
        Project = local.project
        Managedby = "Terraform"
        Owner = "Rajnish"
    }
}

resource "aws_instance" "my_ec2" {
    ami = "ami-07a00cf47dbbc844c"
    instance_type = "t3.micro"
    tags = local.common_tags
}