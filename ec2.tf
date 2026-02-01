resource "aws_instance" "web" {

  ami                    = data.aws_ami.amazon_linux.id  # Amazon Linux 2 - eu-north-1

  instance_type          = "t3.micro"

  subnet_id              = aws_subnet.public_subnet.id

  vpc_security_group_ids = [aws_security_group.web_sg.id]



  user_data = <<-EOF

              #!/bin/bash

              yum update -y

              yum install httpd -y

              systemctl start httpd

              systemctl enable httpd

              echo "<h1>Terraform EC2 Web Server - eu-north-1</h1>" > /var/www/html/index.html

              EOF



  tags = {

    Name = "terraform-web-server-eu-north-1"

  }

}


