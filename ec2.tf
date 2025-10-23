resource "aws_instance" "this" {

  ami = var.ami_id  #mandatory
  instance_type = var.instance  #mandatory
  vpc_security_group_ids = var.sg_ids   #mandatory
  tags = var.ec2-tags  #optional
}