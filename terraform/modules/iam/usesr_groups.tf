# ============================================
# CREATE IAM Group 
# ============================================


resource "aws_iam_group" "developers" {
  name = "${var.project_name}-developers"
  path = "/users/"
}

# Admin Group
resource "aws_iam_group" "admins" {
  name = "${var.project_name}-admins"
  path = "/users/"
}

# DevOps Group
resource "aws_iam_group" "devops" {
  name = "${var.project_name}-devops"
  path = "/users/"
}

# ============================================
# CREATE IAM USERS (5 developers)
# ============================================

locals {
  developers = [
    "dev1",
    "dev2", 
    "dev3",
    "dev4",
    "dev5"
  ]
}

resource "aws_iam_user" "developers" {
  for_each = toset(local.developers)
  
  name = "${var.project_name}-${each.value}"
  path = "/users/"
  
  tags = {
    Environment = "all"
    Role        = "Developer"
  }
}

# Add users to developers group
resource "aws_iam_user_group_membership" "developers" {
  for_each = toset(local.developers)
  
  user = aws_iam_user.developers[each.key].name
  
  groups = [
    aws_iam_group.developers.name
  ]
}

# Force MFA for all users
resource "aws_iam_group_policy" "require_mfa" {
  name  = "${var.project_name}-require-mfa"
  group = aws_iam_group.developers.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "DenyAllExceptListedIfNoMFA"
        Effect = "Deny"
        NotAction = [
          "iam:CreateVirtualMFADevice",
          "iam:EnableMFADevice",
          "iam:GetUser",
          "iam:ListMFADevices",
          "iam:ListVirtualMFADevices",
          "iam:ResyncMFADevice",
          "sts:GetSessionToken"
        ]
        Resource = "*"
        Condition = {
          BoolIfExists = {
            "aws:MultiFactorAuthPresent" = "false"
          }
        }
      }
    ]
  })
}