resource "aws_instance" "jenkins-master" {
  ami           = data.aws_ami.joindevops.id
  instance_type = "t3.small"
  vpc_security_group_ids = [aws_security_group.jenkins.id]
  tags = {
    Name = "jenkins-master"
  }
 
  root_block_device{
    volume_size = 50
    volume_type = "gp3"
  }
  
  user_data = file("master.sh")
}

resource "aws_instance" "jenkins-agent" {
  ami           = data.aws_ami.joindevops.id
  instance_type = "t3.small"
  vpc_security_group_ids = [aws_security_group.jenkins.id] 
  tags = {
    Name = "jenkins-agent"
  }
  
  root_block_device{
    volume_size = 50
    volume_type = "gp3"
  }
  
  user_data = file("agent.sh")
}


resource "aws_security_group" "jenkins" {
  name        = "allow_all_jenkins"
  description = "Allow all inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.default.id
  
  tags = {
    Name = "allow_all_jenkins"
  }

  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }

  egress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
    ipv6_cidr_blocks = ["::/0"]
  }
}


resource "aws_route53_record" "jenkins-master" {
  zone_id = var.zone_id
  name    = "jenkins-master.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.jenkins-master.public_ip]
  allow_overwrite = true
}

resource "aws_route53_record" "jenkins-agent" {
  zone_id = var.zone_id
  name    = "jenkins-agent.${var.domain_name}"
  type    = "A"
  ttl     = 1
  records = [aws_instance.jenkins-agent.private_ip]
  allow_overwrite = true
}