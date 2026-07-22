variable "ami"{
    type =string
    default ="ami-0220d79f3f480ecf5"
}

variable "t3"{
    type =string
    default = "t3.micro"
 }

variable "tags"{
    type= map 
    default= {
    Name="terraform"
    Teraform= "true"
    }
}


variable "sg_name"{
    type= string
    default= "allow-all"
}

variable "cidr"{
    type= list
    default= ["0.0.0.0/0"]
}

variable "from_port"{
    type= number
    default= 0
}