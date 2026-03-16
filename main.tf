data "aws_ami" "amazon_linux" {
  most_recent = true

  owners = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
  }
}

resource "aws_security_group" "app_sg" {
  name        = "${var.project_name}-sg"
  description = "Allow SSH, HTTP, and app port"

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "Node app port"
    from_port   = var.app_port
    to_port     = var.app_port
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    description = "Allow all outbound traffic"
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.project_name}-sg"
  }
}

resource "aws_instance" "app_server" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = var.instance_type
  key_name               = var.key_name
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              set -e

              # update packages
              dnf update -y

              # install tools
              dnf install -y git nginx

              # install Node.js
              curl -fsSL https://rpm.nodesource.com/setup_${var.node_version}.x | bash -
              dnf install -y nodejs

              # install PM2
              npm install -g pm2

              # move to ec2-user home
              cd /home/ec2-user

              # clone forked repo
              git clone ${var.github_repo}

              # IMPORTANT:
              # this folder name must match app_dir_name in terraform.tfvars
              cd /home/ec2-user/${var.app_dir_name}

              # install dependencies
              npm install

              # build app if needed
              ${var.build_command} || true

              # start app with PM2
              # IMPORTANT:
              # start_command must match the project type
              pm2 start "${var.start_command}" --name ${var.project_name}
              pm2 save

              # setup nginx reverse proxy
              cat > /etc/nginx/conf.d/app.conf <<NGINXCONF
              server {
                  listen 80;
                  server_name _;

                  location / {
                      proxy_pass http://127.0.0.1:${var.app_port};
                      proxy_http_version 1.1;
                      proxy_set_header Upgrade \$http_upgrade;
                      proxy_set_header Connection "upgrade";
                      proxy_set_header Host \$host;
                      proxy_cache_bypass \$http_upgrade;
                  }
              }
              NGINXCONF

              rm -f /etc/nginx/conf.d/default.conf || true
              systemctl enable nginx
              systemctl restart nginx
              EOF

  tags = {
    Name = "${var.project_name}-ec2"
  }
}