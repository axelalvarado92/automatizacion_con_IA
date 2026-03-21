resource "aws_pipes_pipe" "event_pipe" {
  name     = "${var.project_name}-${var.environment}-pipe"
  source   = var.stream_arn
  target   = var.target_arn
  role_arn = aws_iam_role.pipe_role.arn

  source_parameters {
    dynamodb_stream_parameters {
      starting_position      = "LATEST"
      batch_size             = 1
      maximum_retry_attempts = 3
    }

    filter_criteria {
      filter {
        pattern = jsonencode({
          eventName = ["INSERT"]
        })
      }
    }
  }

  target_parameters {
    step_function_state_machine_parameters {
      invocation_type = "FIRE_AND_FORGET"
    }
### lo hago con eof para que transformer de texto
input_template = <<EOF
{
  "articleId": "<$.dynamodb.Keys.ArticleId.S>",
  "title": "<$.dynamodb.NewImage.title.S>",
  "content": "<$.dynamodb.NewImage.content.S>"
}
EOF
}
}

resource "aws_iam_role" "pipe_role" {
    name = "${var.project_name}-${var.environment}-pipe-role"
    assume_role_policy = jsonencode({
      Version = "2012-10-17"
      Statement = [
        {
          Effect = "Allow"
          Principal = {
            Service = "pipes.amazonaws.com"
          }
          Action = "sts:AssumeRole"
        }
      ]
    })
  
}

data "aws_iam_policy_document" "pipe_policy_doc" {
  statement {
    sid = "AllowDynamoDBStreamAccess"
    actions = [
      "dynamodb:DescribeStream",
      "dynamodb:GetRecords",
      "dynamodb:GetShardIterator",
      "dynamodb:ListStreams"
    ]
    resources = [var.stream_arn]
  }

  statement {
    sid       = "AllowStepFunctionsExecution"
    actions   = ["states:StartExecution"]
    resources = [var.target_arn]
  }
}

resource "aws_iam_policy" "pipe_policy" {
  name   = "${var.project_name}-${var.environment}-pipe-policy"
  policy = data.aws_iam_policy_document.pipe_policy_doc.json
}


resource "aws_iam_role_policy_attachment" "pipe_attachment" {
    role = aws_iam_role.pipe_role.id
    policy_arn = aws_iam_policy.pipe_policy.arn
  
}
