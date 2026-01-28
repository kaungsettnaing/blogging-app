terraform {

  backend "s3" {
    bucket         = "terraform-jenkins-state-backend"
    region         = "us-east-1"
    key            = "terraform.tfstate"
    dynamodb_table = "terraform-jenkins-state-locks"
    encrypt        = true
  }

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">=6.0"
    }
  }
}

provider "aws" {
  region = var.region
}