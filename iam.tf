
# IAM Roles y Policies - Base para funcionamiento de todo (Lambdas, S3, SQS, Dynamo)
# y también Rol adicional para Redis



# Trust policy para Lambda

data "aws_iam_policy_document" "lambda_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

# Role principal de Lambda
resource "aws_iam_role" "lambda_execution" {
  name               = "${var.project_name}-${var.env}-lambda-execution-role"
  assume_role_policy = data.aws_iam_policy_document.lambda_assume.json
}

# Permisos mínimos para CloudWatch Logs
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}


# Política de acceso a recursos del sistema

data "aws_iam_policy_document" "lambda_access" {
  # Acceso a DynamoDB
  statement {
    sid    = "DynamoAccess"
    effect = "Allow"
    actions = [
      "dynamodb:PutItem",
      "dynamodb:GetItem",
      "dynamodb:UpdateItem",
      "dynamodb:Query",
      "dynamodb:Scan"
    ]
    resources = ["*"] # general
  }

  # Acceso a S3
  statement {
    sid    = "S3Access"
    effect = "Allow"
    actions = [
      "s3:PutObject",
      "s3:GetObject",
      "s3:ListBucket"
    ]
    resources = ["*"]
  }

  # Acceso a SQS
  statement {
    sid    = "SQSAccess"
    effect = "Allow"
    actions = [
      "sqs:SendMessage",
      "sqs:ReceiveMessage",
      "sqs:DeleteMessage",
      "sqs:GetQueueAttributes",
      "sqs:ChangeMessageVisibility"
    ]
    resources = ["*"]
  }

  # Acceso a Secrets Manager
  statement {
    sid       = "SecretsRead"
    effect    = "Allow"
    actions   = ["secretsmanager:GetSecretValue"]
    resources = ["*"]
  }

  # Acceso a Redis (lectura y escritura desde Lambdas)
  statement {
    sid    = "ElastiCacheAccess"
    effect = "Allow"
    actions = [
      "elasticache:DescribeCacheClusters",
      "elasticache:DescribeCacheSubnetGroups"
    ]
    resources = ["*"]
  }
}

# Crear política personalizada
resource "aws_iam_policy" "lambda_access" {
  name   = "${var.project_name}-${var.env}-lambda-access"
  policy = data.aws_iam_policy_document.lambda_access.json
}

# Asociar la política personalizada al rol de Lambda
resource "aws_iam_role_policy_attachment" "lambda_access_attach" {
  role       = aws_iam_role.lambda_execution.name
  policy_arn = aws_iam_policy.lambda_access.arn
}


# Rol base para Redis (ElastiCache)

data "aws_iam_policy_document" "redis_assume" {
  statement {
    effect = "Allow"
    principals {
      type        = "Service"
      identifiers = ["elasticache.amazonaws.com"]
    }
    actions = ["sts:AssumeRole"]
  }
}

resource "aws_iam_role" "redis_role" {
  name               = "${var.project_name}-${var.env}-redis-role"
  assume_role_policy = data.aws_iam_policy_document.redis_assume.json
}


# Outputs importantes

output "lambda_execution_role_arn" {
  description = "ARN del rol de ejecución de Lambda"
  value       = aws_iam_role.lambda_execution.arn
}

output "lambda_policy_arn" {
  description = "ARN de la política Lambda Access"
  value       = aws_iam_policy.lambda_access.arn
}


