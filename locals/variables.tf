variable "common_tags"{
    type= map 
    default= {
    terraform= "true"
    environment= "dev"
    project= "roboshop"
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


variable "project"{
    default= "roboshop"
}

variable "environment"{
    default= "dev"
}

# variable "common"{
#    default= "${var.project}-${var.environment}"
# }
