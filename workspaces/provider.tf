terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.27.0"
    }
  }

  backend "s3" {
      bucket         = "akhil-remote-state"
      key            = "workspace-demo" # we should have unique key for each tf file
      region         = "us-east-1"
     dynamodb_table = "akhil-state-locking"

  }
  }


provider "aws" {
  # Configuration options
  region = "us-east-1"
}