resource "aws_instance" "this" {
  for_each = {
    for inst in local.instances : inst.name => inst
  }

  ami                         = each.value.ami_id
  instance_type               = each.value.instance_type
  vpc_security_group_ids      = [aws_security_group.sg[each.value.env].id]
  subnet_id                   = aws_subnet.public-subnet.id
  associate_public_ip_address = true

  user_data                   = <<-EOF
              #!/bin/bash
              echo "Hello World"
              EOF
  user_data_replace_on_change = true

  tags = {
    Name = each.value.name
    Env  = each.value.env
  }
}
