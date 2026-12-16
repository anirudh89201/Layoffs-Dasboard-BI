locals {
  current_date = formatdate("YYYY-MM-DD",timestamp())
}

terraform {
  required_providers {
    aws={
        source = "hashicorp/aws"
        version = "~> 5.92"
    }
  }
  required_version = ">=1.2"
  backend "s3" {
    region = "us-east-1"
    bucket = "terraform-state-bucket-us-east-1-12354"
    key="dev/Layoffs-BI-dashboard"
  }
}

provider "aws" {
  region = "us-east-1"
}
resource "aws_s3_bucket" "bronze_bucket" {
  bucket = "layoffs-bronze-bucket-89201"
  tags={
    Name="bronze-bucket"
    environment="dev"
  } 
}
resource "aws_s3_bucket_notification" "bronze_bucket" {
  bucket      = aws_s3_bucket.bronze_bucket.id
  eventbridge = true
}
