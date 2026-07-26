resource "aws_instance" "instance"{
    ami= local.ami
    instance_type = local.instance_type
    vpc_security_group_ids=[aws_security_group.allow-all.id]

    tags= local.tags
}

resource "aws_security_group" "allow-all"{
    name= "allow-all"

    egress {
        from_port   = var.from_port
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr

    }

     ingress {
        from_port   = var.from_port
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = var.cidr

    }
    
    tags= merge(
        var.common_tags,
        {
        name= "${local.common}-allow-all"
        }
    )


}