resource "aws_instance" "web1" {
  ami           = "ami-042b4708b1d05f512" # Ubuntu 22.04 in eu-north-1 (change if needed)
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public_subnet_1.id
  key_name      = "darshan-9"

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              echo "Hello from Web1" > /var/www/html/index.html
              systemctl start apache2
              EOF

  tags = { Name = "WebServer1" }
}

resource "aws_instance" "web2" {
  ami           = "ami-042b4708b1d05f512" # Ubuntu 22.04 in eu-north-1 (change if needed)
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.public_subnet_2.id
  key_name      = "darshan-9"

  vpc_security_group_ids = [aws_security_group.ec2_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt update -y
              apt install -y apache2
              echo "Hello from Web2" > /var/www/html/index.html
              systemctl start apache2
              EOF

  tags = { Name = "WebServer2" }
}