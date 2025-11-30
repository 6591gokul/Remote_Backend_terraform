

variable "instance_type" {
  default = "t3.micro"
  type    = string
}
variable "ami_id" {
  default = "ami-02d26659fd82cf299"
  type    = string
}
variable "default_volume_size" {
  default = 10
  type    = number
}
variable "volume_type" {
  default = "gp3"
  type    = string
}
variable "env" {
  default = "dev"
  type = string
}
