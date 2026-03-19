resource "aws_sfn_state_machine" "sfn_state" {
  name     = "${var.project_name}-${var.environment}-state-machine"
  role_arn = aws_iam_role.sfn_role.arn

  definition = jsonencode({
  Comment = "Article processing pipeline"
  StartAt = "GenerateSummary"
  States = {
    GenerateSummary = {
      Type     = "Task"
      Resource = "arn:aws:states:::lambda:invoke"
      Parameters = {
        FunctionName = var.lambda_summary_arn
        "Payload.$"  = "$"
      }
      OutputPath = "$.Payload"
      Next       = "SocialMediaPost"
    }

    SocialMediaPost = {
      Type       = "Parallel"
      InputPath  = "$"
      ResultPath = "$.results"
      Branches = [
        {
          StartAt = "PostToLinkedin"
          States = {
            PostToLinkedin = {
              Type     = "Task"
              Resource = "arn:aws:states:::lambda:invoke"
              Parameters = {
                FunctionName = var.lambda_linkedin_arn
                "Payload.$"  = "$"
              }
              OutputPath = "$.Payload"
              End        = true
            }
          }
        },
        {
          StartAt = "PostToX"
          States = {
            PostToX = {
              Type     = "Task"
              Resource = "arn:aws:states:::lambda:invoke"
              Parameters = {
                FunctionName = var.lambda_x_arn
                "Payload.$"  = "$"
              }
              OutputPath = "$.Payload"
              End        = true
            }
          }
        }
      ]
      Next = "SendEmail"
    }

    SendEmail = {
      Type     = "Task"
      Resource = "arn:aws:states:::lambda:invoke"
      Parameters = {
        FunctionName = var.lambda_email_arn
        "Payload.$"  = "$"
      }
      OutputPath = "$.Payload"
      End        = true
    }
  }
})

  tags = {
    Environment = var.environment
    Project     = var.project_name
  }

  depends_on = [
  aws_iam_role_policy.sfn_logging,
 ]
}


resource "aws_iam_role" "sfn_role" {
    name = "${var.project_name}-${var.environment}-sfn-role"
    assume_role_policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect = "Allow"
                Principal = {
                    Service = "states.amazonaws.com"
                }
                Action = "sts:AssumeRole"
            }
        ]
    })
  
}

resource "aws_iam_role_policy" "sfn_policy" {
    name = "${var.project_name}-${var.environment}-sfn-policy"
    role = aws_iam_role.sfn_role.id

    policy = jsonencode({
        Version = "2012-10-17"
        Statement = [
            {
                Effect = "Allow"
                Action = [
                    "lambda:InvokeFunction"
                ]
                Resource = flatten([         ### hacer lista de otra lista
              [
                var.lambda_summary_arn,
                var.lambda_linkedin_arn,
                var.lambda_x_arn,
                var.lambda_email_arn
              ],
              [
               "${var.lambda_summary_arn}:*",
               "${var.lambda_linkedin_arn}:*",
               "${var.lambda_x_arn}:*",
               "${var.lambda_email_arn}:*"
              ]
            ])
          }
        ]
    })
  
}

resource "aws_iam_role_policy" "sfn_logging" {
  name = "${var.project_name}-${var.environment}-sfn-logging"
  role = aws_iam_role.sfn_role.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogDelivery",
          "logs:GetLogDelivery",
          "logs:UpdateLogDelivery",
          "logs:DeleteLogDelivery",
          "logs:ListLogDeliveries",
          "logs:PutLogEvents",
          "logs:CreateLogStream",
          "logs:CreateLogGroup",
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams"
          ]
        Resource = "*"
      },
      {
        Effect = "Allow"
        Action = [
          "logs:PutLogEvents",
          "logs:CreateLogStream"
        ]
        Resource = "${var.log_group_arn}:*"
      }
    ]
  })
}