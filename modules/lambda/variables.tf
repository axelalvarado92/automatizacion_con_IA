variable "function_name" {
    description = "The name of the lambda function"
    type = string
}

variable "filename" {
    description = "The filename of the lambda function"
    type = string
}

variable "runtime" {
    description = "The runtime environment for the lambda function"
    type = string
}

variable "handler" {
    description = "The handler for the lambda function"
    type = string
}

variable "memory_size" {
    description = "The memory size for the lambda function"
    type = number
}

variable "environment_variables" {
    description = "The environment variables for the lambda function"
    type = map(string)
}

variable "tags" {
    description = "A map of tags to add to all resources"
    type = map(string)
    default = {}
  
}

variable "timeout" {
    description = "The timeout for the lambda function"
    type = number
}

variable "dynamodb_table_arns" {
    description = "The ARNs of the dynamodb tables to use for the lambda function"
    type = list(string)
}
