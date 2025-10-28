output "vpc_output_id" {
  value = aws_vpc.main.id
}

output "az_info" {
    value = data.aws_availability_zones.available
    
}