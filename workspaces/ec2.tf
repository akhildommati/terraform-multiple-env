resource "aws_instance" "this" {
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = lookup(var.instance, terraform.workspace)
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
  tags = {
    Name    = "terraform-demo-${terraform.workspace}"
    Purpose = "terraform-practice"
  }
}
resource "aws_security_group" "allow_tls" {
  name        = "allow_tls_${terraform.workspace}"
  description = "Allow TLS inbound traffic and all outbound traffic"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_tls"
  }

}