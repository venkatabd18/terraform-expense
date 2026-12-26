variable "ingress_rules" {
  type        = list
  default     = [
    {
        from_port = 22
        to_port = 22
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "ssh port"
    },
    {
        from_port = 80
        to_port = 80
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
        description = "http port"
    }
  ]  
}

variable "instance_names" {
    default = ["mysql", "backend", "frontend"]
}

variable "common_tags" {
    default = {
        project = "expense"
        terraform = true
    }
}

variable "zone_id" {
    default = "Z0315695108KGJL0BAX98"
}

variable "domain_name" {
    default = "venra.online"
}
