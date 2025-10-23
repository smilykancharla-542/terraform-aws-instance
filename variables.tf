variable "ami_id" {
    type = string
    description = "please provide AMI_ID for aws instance creation"

}

variable "instance" {
    type = string
    validation {
    condition     = contains(["t2.micro", "t3.small"], var.instance)
    error_message = "Invalid instance type. Allowed types are t2.micro, t3.small"
  }
    description = "please provide INSTANCE_TYPE for aws instance creation"

  }

variable "sg_ids"{
    type = list
    description = "please provide SG_IDS for aws instance creation"
}

variable "ec2-tags" {
    type = map  
    default = {}    ###making its a optional variable
}