data "aws_ami" "aws_ami" {
  most_recent      = true
  owners           = ["992382739861"]

  filter {
    name   = "name"
    values = ["eks-auto-nvidia-1.30-x86_64-20241208-2"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

output "aws-ami"{
    value= data.aws_ami.aws_ami.id
}