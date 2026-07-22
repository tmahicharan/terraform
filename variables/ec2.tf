resource "aws_instance" "instance"{
    ami= var.ami
    instance_type = var.t3
    vpc_security_group_ids=[aws_security_group.allow-all.id]
    tags= var.tags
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
    
    tags={
        Name= var.sg_name

    }

}