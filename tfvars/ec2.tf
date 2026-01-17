resource "aws_instance" "expense" {
  count=length(var.instances)
  #count = 3
  ami                    = "ami-0220d79f3f480ecf5"
  instance_type          = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_tls.id]
#   tags = {
#     Name    = var.instances[count.index]
#     Purpose = "terraform-practice"
#   }
# }
tags = merge(
  var.common_tags, 
  {
    Name = "${var.project}-${var.environment}-${var.instances[count.index]}" #e.g., expense-development-mysql expense-production-frontend
  }
  
  )      
}

resource "aws_security_group" "allow_tls" {
  name        = "${var.project}-${var.environment}" #e.g., expense-development expense-production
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
    Name = "${var.project}-${var.environment}"
  }

}