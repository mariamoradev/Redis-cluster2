
# Seguridad de Redis


resource "aws_security_group" "redis_sg" {
  name        = "${var.project_name}-${var.env}-redis-sg"
  description = "Permite tráfico para Redis"
  vpc_id      = aws_vpc.redis_vpc.id

  ingress {
    description = "Permitir acceso a Redis"
    from_port   = 6379
    to_port     = 6379
    protocol    = "tcp"
    cidr_blocks = [var.vpc_cidr]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-${var.env}-redis-sg"
  }
}
