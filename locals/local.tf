locals {
    instance_type= "t3.micro"
    common= "${var.project}-${var.environment}"
    ami= data.aws_ami.aws_ami.id
    tags= merge(
        var.common_tags,
        {
        name= "${local.common}-local-demo"
        }
    )
}