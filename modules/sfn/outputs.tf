output "sfn_arn" {
    value = aws_sfn_state_machine.sfn_state.arn
}

output "log_group_arn_debug" {
  value = var.log_group_arn
}