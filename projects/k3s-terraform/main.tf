resource "aws_instance" "k3s" {
  ami                    = "ami-014ae5e1fc799a543"
  instance_type          = "t3.small"
  subnet_id              = "subnet-0dd70d4eb225da764"
  key_name               = "navitha-k3s-key"
  iam_instance_profile   = "Navitha-K3s-Terraform-Role"
  vpc_security_group_ids = ["sg-0cd1902c449867a91"]

  monitoring = false

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
  }

  root_block_device {
    volume_size           = 20
    volume_type           = "gp3"
    iops                  = 3000
    throughput            = 125
    encrypted             = false
    delete_on_termination = true

    tags = {
      Name = "navitha-k3s-lab"
    }
  }

  tags = {
    Name = "navitha-k3s-lab"
  }
}

resource "aws_security_group" "k3s_sg" {
  name        = "navitha-k3s-SG"
  description = "navitha-k3s-SG"
  vpc_id      = "vpc-00dec06b778d933ef"

  ingress {
    description = ""
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["171.76.105.227/32"]
  }

  ingress {
    description = ""
    from_port   = 30080
    to_port     = 30080
    protocol    = "tcp"
    cidr_blocks = ["171.76.105.227/32"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
