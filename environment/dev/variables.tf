variable "region" {
    default = "us-east-1"
    description = "Region en la que se crearán los recursos"
    type = string
}

variable "project_name" {
    description = "Nombre del proyecto"
    type = string
    default = "automatizacion"
}

variable "environment" {
    description = "Entorno"
    type = string
    default = "dev"
}

variable "openai_api_key" {
  type      = string
  sensitive = true
}