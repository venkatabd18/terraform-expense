resource "aws_security_group" "expense_sg" {
    name = "expense"
    description = "created for expense project"
    egress {
        from_port = 0
        to_port = 0
        protocol = "tcp"
        cidr_blocks = ["0.0.0.0/0"]
    }
    dynamic "ingress" {
        for_each = var.ingress_rules
        content {
            from_port = ingress.value["from_port"]
            to_port = ingress.value["to_port"]
            protocol = ingress.value["protocol"]
            cidr_blocks = ingress.value["cidr_blocks"]
        }
    }
    tags = merge(
        var.common_tags,
        {
            Name = "expense_sg"
        }
    )
}

resource "aws_instance" "expense" {
    for_each = var.instance_names
    ami = data.aws_ami.joindevops.id
    instance_type = each.value
    vpc_security_group_ids = [aws_security_group.expense_sg.id]
    tags = merge(
        var.common_tags,
        {
            Name = each.key
        }
    )
}

resource "aws_route53_record" "expense" {
    for_each = aws_instance.expense
    zone_id = var.zone_id
    name = each.key == "frontend" ? var.domain_name : "${each.key}.${var.domain_name}"
    type = "A"
    ttl = 1
    records = each.key == "frontend" ? [each.value.public_ip] : [each.value.private_ip]
    allow_overwrite = true
}