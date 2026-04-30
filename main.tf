terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  cloud {
    organization = "Keerthi-9"

    workspaces {
      name = "eks-workspace"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

module "vpc" {
  source = "./Module/VPC"
}

module "eks" {
  source       = "./Module/EKS"
  subnet_ids   = module.vpc.public_subnet_ids
  cluster_name = "my-eks-cluster"
}
