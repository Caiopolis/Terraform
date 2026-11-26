//Documentação para usar remote state de outra s3: https://developer.hashicorp.com/terraform/language/backend/s3#data-source-configuration

terraform {
  required_version = ">= 1.3.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket = "cmoreira-s3-terraform"
    key    = "aws-vm/terraform.tfstate"
    region = "us-east-1"
  }
}


provider "aws" {

  region = "us-east-1"

  default_tags {
    tags = {
      owner      = "cmoreira"
      managed_by = "terraform"
    }
  }
}

data "terraform_remote_state" "vpc" {
  backend = "s3"
  config = {
    bucket = "cmoreira-s3-terraform"
    key    = "aws-vpc/terraform.tfstate"
    region = "us-east-1"
  }
}