
# AWS provider configuration
provider "aws" {
  region = "ap-southeast-2" # AWS region where resources are created
}

# Create an IAM role for Lambda
resource "aws_iam_role" "lambda_role" {
  name = "terraform_lambda_role" # IAM role name

  # Allows AWS Lambda service to assume (use) this role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [{
      Action = "sts:AssumeRole" # Allows Lambda to use this role

      Effect = "Allow"

      Principal = {
        Service = "lambda.amazonaws.com" # AWS Lambda service
      }
    }]
  })
}

# Attach permission to Lambda for writing logs to CloudWatch
resource "aws_iam_role_policy_attachment" "lambda_logs" {
  role = aws_iam_role.lambda_role.name # IAM role name

  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
  # AWS managed policy for basic Lambda logging permissions
}

# Create the AWS Lambda function
resource "aws_lambda_function" "my_lambda" {

  function_name = "terraform-lambda" # Lambda function name in AWS

  filename = data.archive_file.lambda_zip.output_path
  # Location of the ZIP file containing Python code

  source_code_hash = data.archive_file.lambda_zip.output_base64sha256
  # Calculates hash of ZIP file to detect code changes

  role = aws_iam_role.lambda_role.arn
  # IAM role ARN that Lambda uses for permissions

  handler = "lambda_function.lambda_handler"
  # Python file name = lambda_function
  # Function name = lambda_handler

  runtime = "python3.12" # Python version used by Lambda
}

# Create a ZIP file from the Python source code
data "archive_file" "lambda_zip" {
  type = "zip" # Specifies ZIP format

  source_file = "${path.module}/lambda_function.py"
  # Python source file to be zipped

  output_path = "${path.module}/lambda_function.zip"
  # Name and location of the generated ZIP file
}
