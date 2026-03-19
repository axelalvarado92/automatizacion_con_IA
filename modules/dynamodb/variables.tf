variable "project_name" {
    description = "The name of the project"
    type = string
}

variable "environment" {
    description = "The environment to deploy to"
    type = string
}

variable "billing_mode" {
    description = "dynamo db billing mode"
    type = string
    default = "PAY_PER_REQUEST"
}

variable "stream_enabled" {
    description = "dynamo db stream enabled"
    type = bool
    default = true
}

variable "stream_view_type" {
    description = "dynamo db stream view type"
    type = string
}

variable "table_name" {
    description = "dynamo db table name"
    type = string
  
}