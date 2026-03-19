resource "aws_apigatewayv2_api" "http_api" {
  name                       = "${var.project_name}-${var.environment}-api"
  protocol_type              = "HTTP"
}

resource "aws_apigatewayv2_integration" "lambda_integration" {
  api_id           = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_method        = "POST"
  integration_uri           = var.function_arn
  payload_format_version = "2.0"
}

resource "aws_lambda_permission" "api_permission" {
  statement_id  = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.function_arn
  principal     = "apigateway.amazonaws.com"
  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"  ### restringe quién puede invocar la Lambda.
}

resource "aws_apigatewayv2_route" "post_articles" {
    api_id    = aws_apigatewayv2_api.http_api.id
    route_key = "POST /articles"
    target    = "integrations/${aws_apigatewayv2_integration.lambda_integration.id}"
}

resource "aws_apigatewayv2_stage" "api_stage" {
    api_id      = aws_apigatewayv2_api.http_api.id
    name        = "$default"      ### Esto permite que la API funcione sin incluir stage en la URL.
    auto_deploy = true
}