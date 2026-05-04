output "acs_tg" {
  value = aws_lb_target_group.acs.arn
}

output "bengine_tg" {
  value = aws_lb_target_group.bengine.arn
}

output "risk_tg" {
  value = aws_lb_target_group.risk.arn
}