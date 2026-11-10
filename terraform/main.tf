terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region  = "us-east-2"
  profile = "default"
}

data "aws_instance" "existing" {
  instance_id = "i-08ba65a55e8dc3ccc"
}

resource "aws_instance" "devops_servers" {
  for_each = toset([
    "terraform-QA",
    "terraform-UAT"
  ])

  ami                    = data.aws_instance.existing.ami
  instance_type          = "t3.micro"
  subnet_id              = data.aws_instance.existing.subnet_id
  vpc_security_group_ids = data.aws_instance.existing.vpc_security_group_ids
  key_name               = data.aws_instance.existing.key_name

  monitoring    = true
  ebs_optimized = true

  metadata_options {
    http_endpoint = "enabled"
    http_tokens   = "required"
  }

  tags = {
    Name      = each.key
    ManagedBy = "Terraform"
  }
}