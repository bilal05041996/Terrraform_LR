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

