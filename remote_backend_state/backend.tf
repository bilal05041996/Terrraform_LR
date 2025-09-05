terraform {
  backend "s3" {
    bucket = "bilal-s3-demo-xyz"
    key    = "bilal/terraform.tfstate"
    region = "ap-south-1"
    dynamodb_table = "terraform_lock"
  }
}


