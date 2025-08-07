resource "aws_instance" "web" {
  ami                         = "ami-0c2b8ca1dad447f8a"
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = var.subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.web_sg.id]
  iam_instance_profile        = aws_iam_instance_profile.ssm_profile.name
  user_data                   = file("user_data/install_apache_php.sh")

  tags = {
    Name = "WebServer"
  }
}