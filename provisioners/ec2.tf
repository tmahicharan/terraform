resource "aws_instance" "instance"{
    ami= "ami-0220d79f3f480ecf5"
    instance_type = "t3.micro"
    vpc_security_group_ids=[aws_security_group.allow-all.id]
    tags={
        Name= "terraform"
        Teraform= "true"

    }


provisioner "local-exec"{
    command= "echo ${self.public_ip} > inventory"
}

provisioner "local-exec"{
    command= "echo instance is destroyed"
    when =destroy
}
connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = self.public_ip
}
provisioner "remote-exec"{
    inline=[

        " sudo systemctl stop nginx "
    ]
    when= destroy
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