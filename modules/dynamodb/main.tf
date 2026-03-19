resource "aws_dynamodb_table" "article_table" {
  name           = "${var.project_name}-${var.environment}-dynamodb"
  billing_mode   = var.billing_mode
  hash_key       = "ArticleId"

  stream_enabled   = var.stream_enabled
  stream_view_type = var.stream_view_type

  attribute {
    name = "ArticleId"
    type = "S"
  }

  tags = {
    Name        = var.project_name
    Environment = var.environment
  }
}
