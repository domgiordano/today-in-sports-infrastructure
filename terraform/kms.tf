#**********************
# AWS-managed SSM key
#
# SecureString parameters are encrypted under this unless a CMK is named. The
# Lambda role needs decrypt on it to read any secret — see iam_lambda.tf.
#**********************

data "aws_kms_alias" "ssm" {
  name = "alias/aws/ssm"
}
