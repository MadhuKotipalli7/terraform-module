provider "aws" {
    region = "us-east-1"
}
module "project_ec2" {
  source = "./ec2module"

  ami_id         = "ami-08a6efd148b1f7504" # Example AMI ID
  instance_type  = "t2.micro"
  key_name       = "terraform-linux"  #replace your key
  cidr           = "0.0.0.0/0"
}

output "public_ip_address" {
  value = module.project_ec2.public_ip_address
}

output "private_ip_address" {
  value = module.project_ec2.private_ip_address
}

