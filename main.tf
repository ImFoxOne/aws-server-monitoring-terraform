# 1. අපි පාවිච්චි කරන්නේ AWS
provider "aws" {
  region = "us-east-1"
}

# 2. අලුත්ම Ubuntu වර්ෂන් එක ඔටෝ හොයාගන්න
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical
  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }
}

# 3. Security Group එක හදමු (Port 80 සහ 22 ඕපන් කරන්න)
resource "aws_security_group" "web_sg" {
  name        = "terraform-web-sg"
  description = "Allow HTTP and SSH"

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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
}

# 4. EC2 සර්වර් එක හදමු
resource "aws_instance" "my_server" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.micro"
  key_name               = "terraform-key" # <- මේක වෙනස් කරන්න!
  vpc_security_group_ids = [aws_security_group.web_sg.id]

  # සර්වර් එක හැදුණ ගමන් ඉබේම Docker දාන්න විධානය
  user_data = <<-EOF
              #!/bin/bash
              sudo apt update -y
              sudo apt install docker.io -y
              sudo systemctl start docker
              sudo systemctl enable docker
              sudo usermod -aG docker ubuntu
              EOF

  tags = {
    Name = "Terraform-Automated-Server"
  }
}

# 5. හැදුණට පස්සේ අලුත් IP එක අපිට පෙන්නන්න
output "server_public_ip" {
  value = aws_instance.my_server.public_ip
}