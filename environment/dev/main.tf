module "dynamodb" {
  source = "../../modules/dynamodb"
  project_name =var.project_name
  environment = var.environment
  table_name       = "events"
  stream_enabled   = true
  stream_view_type = "NEW_IMAGE"
  billing_mode     = "PAY_PER_REQUEST"
}

module "apigateway" {
  source = "../../modules/apigateway"

  project_name = var.project_name
  environment = var.environment


  stage_name = "dev"
  
  function_arn = module.lambdas["create_article"].function_arn
}
################################################################
module "stepfunctions" {
  source = "../../modules/sfn"

  log_group_arn = aws_cloudwatch_log_group.sfn_logs.arn

  project_name = "automatizacion"
  environment = "dev"

  lambda_summary_arn  = module.lambdas["generate_summary"].function_arn
  lambda_linkedin_arn = module.lambdas["post_to_linkedin"].function_arn
  lambda_x_arn        = module.lambdas["post_to_x"].function_arn
  lambda_email_arn    = module.lambdas["send_email"].function_arn
}
resource "aws_cloudwatch_log_group" "sfn_logs" {
  name = "/aws/stepfunctions/${var.project_name}-${var.environment}"
}
################################################################

module "event_pipe" {
  source = "../../modules/event_pipe"

  project_name = "automatizacion"
  environment = "dev"

  stream_arn     = module.dynamodb.stream_arn
  target_arn = module.stepfunctions.sfn_arn
}

### Modulos Lambda

data "archive_file" "lambda_zip" {
  for_each = local.lambdas

  type        = "zip"
  source_dir  = "${path.root}/../../lambdas/${each.key}"       
  output_path = "../../build/${each.key}.zip"
}

locals {
  lambdas = {

    create_article = {
      handler     = "lambda_function.handler"
      runtime     = "python3.11"
      memory_size = 128
      timeout     = 30

      environment_variables = {
        TABLE_NAME = module.dynamodb.table_name
      }
    }

    generate_summary = {
      handler     = "lambda_function.handler"
      runtime     = "python3.11"
      memory_size = 128
      timeout     = 30

      environment_variables = {
        OPENAI_API_KEY = var.openai_api_key
      }
    }

    post_to_linkedin = {
      handler     = "lambda_function.handler"
      runtime     = "python3.11"
      memory_size = 128
      timeout     = 30

      environment_variables = {}
    }

    post_to_x = {
      handler     = "lambda_function.handler"
      runtime     = "python3.11"
      memory_size = 128
      timeout     = 30

      environment_variables = {}
    }

    send_email = {
      handler     = "lambda_function.handler"
      runtime     = "python3.11"
      memory_size = 128
      timeout     = 30

      environment_variables = {
        EMAIL_TO = "demo@email.com"
      }
    }
  }
}

module "lambdas" {
  source = "../../modules/lambda"

  for_each = local.lambdas

  function_name = each.key
  handler       = each.value.handler
  runtime       = each.value.runtime
  timeout       = each.value.timeout
  memory_size   = each.value.memory_size

  environment_variables = each.value.environment_variables
  
  filename = data.archive_file.lambda_zip[each.key].output_path

  dynamodb_table_arns = [module.dynamodb.table_arn]
}

