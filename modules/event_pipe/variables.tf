variable "project_name" {
    description = "The name of the project"
    type = string
  
}

variable "environment" {
    description = "The environment where the resources will be deployed"
    type = string
  
}
variable "stream_arn" {
    description = "The name of stream"
    type = string
  
}

variable "target_arn" {
    description = "The arn of step functions"
    type = string
  
}
