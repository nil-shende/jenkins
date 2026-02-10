variable "region" {
  type = string
  default = "us-east-1"
}
variable "vpc_cidr" {
  type = string
  
}
variable "public_subnet_cidr" {
  type = string
  
}
variable "availability_zone" {
  type = string
 
}
/*variable "ami" {
  type = string
  
}*/
variable "instance_type" {
  type = string
  
}