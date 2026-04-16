terraform {
  backend "s3" {
    bucket = "s3-files-tf-state-bucket"
    key    = "s3-files/terraform.tfstate"
    region = "us-east-1"

  }
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.41.0"
    }
random = {
source = "hashicorp/random"
version = "3.8.1"
}
  }
}

provider "aws" {
  region = "us-east-1"
}
