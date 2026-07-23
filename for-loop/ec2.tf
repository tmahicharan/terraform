resource "aws_instance" "instance"{
    for_each= toset(var.instances)
    ami= "ami-0220d79f3f480ecf5"
    instance_type = each.value
    vpc_security_group_ids=[aws_security_group.allow-all.id]
    tags={
        Name= each.key
        Teraform= "true"

    }

}

resource "aws_security_group" "allow-all"{
    name= "allow-all"

    egress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }

     ingress {
        from_port   = 0
        to_port     = 0
        protocol    = "-1"
        cidr_blocks = ["0.0.0.0/0"]

    }
    
    tags={
        Name= "allow-all"

    }

}