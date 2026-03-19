variable "project_name" {
    description = "The name of the project"
    type = string
}

variable "environment" {
    description = "The environment to deploy to"
    type = string
}

variable "function_arn" {
    description = "The arn of the function"
    type = string
  
}

variable "stage_name" {
    description = "The name of the stage"
    type = string
  
}
