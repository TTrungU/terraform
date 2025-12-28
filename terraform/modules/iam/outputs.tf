output "developer_usernames" {
  description = "List of developer IAM usernames"
  value       = [for user in aws_iam_user.developers : user.name]
}

output "developers_group_name" {
  description = "Developers IAM group name"
  value       = aws_iam_group.developers.name
}

output "budget_name" {
  description = "AWS Budget name"
  value       = aws_budgets_budget.monthly_cost.name
}