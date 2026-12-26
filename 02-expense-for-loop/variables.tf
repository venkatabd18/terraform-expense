variable ingress_rules {
  type        = map
  default     = {
    ssh = {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    http = {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
  }  
}

variable "common_tags" {
    default = {
        project = "expense"
        terraform = "true"
    }
}

variable instance_names {
  type        = map
  default     = {
    mysql = "t3.micro"
    backend = "t3.micro"
    frontend = "t3.micro"
  }  
}

variable zone_id {
    default = "Z0315695108KGJL0BAX98"
}

variable domain_name {
    default = "venra.online"
}
