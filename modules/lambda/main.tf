resource "aws_lambda_function" "generic_lambda" {
    filename         = var.filename
    function_name    = var.function_name
    role             = aws_iam_role.lambda_role.arn
    handler          = var.handler
    runtime          = var.runtime
    timeout          = var.timeout
    memory_size      = var.memory_size
    source_code_hash = filebase64sha256(var.filename)
    
    environment {
      variables = var.environment_variables
    }
}

resource "aws_iam_role" "lambda_role" {
  name = "${var.function_name}-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"
        Sid    = ""
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      },
    ]
  })

  tags = var.tags
}

data "aws_iam_policy_document" "dynamodb_policy_doc" {
  
  count = length(var.dynamodb_table_arns) > 0 ? 1 : 0

  statement {
    sid = "AllowDynamoDBTableOperations"
    
    actions = [
      "dynamodb:GetItem",
      "dynamodb:PutItem",
      "dynamodb:UpdateItem",
      "dynamodb:DeleteItem",
      "dynamodb:Query",
      "dynamodb:Scan"
    ]

    resources = var.dynamodb_table_arns
  }
}

resource "aws_iam_policy" "dynamodb_policy" {
  count = length(var.dynamodb_table_arns) > 0 ? 1 : 0
  name   = "${var.function_name}-dynamodb-policy"
  policy = data.aws_iam_policy_document.dynamodb_policy_doc[0].json
}

resource "aws_iam_role_policy_attachment" "dynamodb_attachment" {
  count      = length(var.dynamodb_table_arns) > 0 ? 1 : 0           
  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.dynamodb_policy[0].arn
}

resource "aws_iam_role_policy_attachment" "lambda_logs" {
    role       = aws_iam_role.lambda_role.name
    policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

