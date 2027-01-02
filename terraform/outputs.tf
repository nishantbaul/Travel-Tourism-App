output "ec2_public_ip" {
  value = aws_instance.travel_server.public_ip
}