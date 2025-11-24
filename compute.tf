resource "aws_instance" "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro" # Free tier eligible in eu-north-1
  key_name      = var.key_name

  vpc_security_group_ids = [aws_security_group.web_app_sg.id]

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name = "AgencyWebApp"
  }
}
