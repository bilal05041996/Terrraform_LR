provider "aws" {
    region = "ap-south-1"
}

resource "aws_instance" "bilal" {
    instance_type = "t2.micro"
    ami = "ami-02d26659fd82cf299"
    subnet_id = "subnet-0e5a21d1479bfeac4"

    tags = {
       Name = "bilal-server"
    }
}

resource "aws_s3_bucket" "s3_bucket" {
    bucket = "bilal-s3-demo-xyz"
}

resource "aws_dynamodb_table" "terraform_lock" {
    name = "terraform-lock"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "LockID"

    attribute {
        name = "LockID"
        type ="S"
    }
}
