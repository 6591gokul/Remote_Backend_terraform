
/*
output "ec2_public_dns" {
  value = {
    for k, instance in aws_instance.my-instance : k =>public_dns
  }
}

output "ec2_private_ip" {
  value = {
    for k, instance in aws_instance.my-instance : k=> private_ip
  }
}

output "ec2_public_ip" {
  value = {
    for instance in aws_instance.my-instance : key.public_ip
  }
}
  */
