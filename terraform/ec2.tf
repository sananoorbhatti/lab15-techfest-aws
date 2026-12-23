resource "aws_instance" "web" {
  count = var.web_server_count

  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public[count.index % 2].id

  key_name = aws_key_pair.techfest.key_name

  vpc_security_group_ids = [
    aws_security_group.web_servers.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-web-${count.index + 1}"
    Role = "WebServer"
  }
}

resource "aws_instance" "load_balancer" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  subnet_id = aws_subnet.public[0].id

  key_name = aws_key_pair.techfest.key_name

  vpc_security_group_ids = [
    aws_security_group.load_balancer.id
  ]

  associate_public_ip_address = true

  tags = {
    Name = "${var.project_name}-load-balancer"
    Role = "LoadBalancer"
  }
}
