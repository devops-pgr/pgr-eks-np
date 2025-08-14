resource "aws_security_group" "ssh" {
  name = "${var.vpc_name}-ssh"
  description = "Allow SSH access"
  vpc_id = aws_vpc.pgr-vpc.id
  
  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port   = 0
    protocol  = "-1" # All protocols
    cidr_blocks = ["0.0.0.0/0"]
  }
  tags = {
    Name = "${var.vpc_name}-ssh-sg"
  }
}

resource "aws_security_group" "eks-cluster" {
  name        = "eks-cluster-sg"
  description = "Allow all inbound traffic"
  vpc_id      = aws_vpc.pgr-vpc.id

  ingress {
    from_port   = 0
    to_port     = 65535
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
    Name = "eks-cluster"
    "kubernetes.io/role/elb" = "1"
  }
}

