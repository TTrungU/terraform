resource "aws_iam_group_policy" "developers_policy" {
  name  = "${var.project_name}-developers-policy"
  group = aws_iam_group.developers.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          # ECS - để xem logs và task status
          "ecs:DescribeServices",
          "ecs:DescribeTasks",
          "ecs:DescribeTaskDefinition",
          "ecs:ListTasks",
          
          # ECR - để push images
          "ecr:GetAuthorizationToken",
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:PutImage",
          "ecr:InitiateLayerUpload",
          "ecr:UploadLayerPart",
          "ecr:CompleteLayerUpload",
          
          # CloudWatch Logs - để debug
          "logs:DescribeLogGroups",
          "logs:DescribeLogStreams",
          "logs:GetLogEvents",
          "logs:FilterLogEvents",
          
          # S3 - Read artifacts
          "s3:ListBucket",
          "s3:GetObject",
          
          # Secrets Manager - Read only
          "secretsmanager:GetSecretValue",
          "secretsmanager:DescribeSecret"
        ]
        Resource = "*"
      },
      {
        # Deny production modifications
        Effect = "Deny"
        Action = [
          "rds:DeleteDBInstance",
          "rds:ModifyDBInstance",
          "ec2:TerminateInstances"
        ]
        Resource = "*"
        Condition = {
          StringEquals = {
            "aws:ResourceTag/Environment" = "production"
          }
        }
      }
    ]
  })
}

# Admin Policy - Full access except billing
resource "aws_iam_group_policy_attachment" "admins_poweruser" {
  group      = aws_iam_group.admins.name
  policy_arn = "arn:aws:iam::aws:policy/PowerUserAccess"
}

# DevOps Policy - Full access
resource "aws_iam_group_policy_attachment" "devops_admin" {
  group      = aws_iam_group.devops.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
