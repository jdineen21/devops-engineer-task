resource "aws_security_group" "sg" {
  for_each = {
    for_each = var.envs
  }

  name        = "sg1${each.key}"
  description = "Security group for ${each.key}"
  vpc_id      = aws_vpc.public-vpc.id
  ingress {
    from_port   = 8080
    to_port     = 65535
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = each.value.name
    Env  = each.value.env
  }
}