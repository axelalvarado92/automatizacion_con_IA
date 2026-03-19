variable "project_name" {
    description = "The name of the project"
    type = string
  
}

variable "environment" {
    description = "The environment to deploy to"
    type = string
}

variable "lambda_summary_arn" {
    description = "ARN of the lambda function"
    type = string
  
}

variable "lambda_linkedin_arn" {
    description = "ARN of the lambda function"
    type = string
  
}

variable "lambda_x_arn" {
    description = "ARN of the lambda function"
    type = string
  
}

variable "lambda_email_arn" {
    description = "ARN of the lambda function"
    type = string
  
}

variable "log_group_arn" {
  type = string
}