resource "aws_config_configuration_recorder" "recorder" {
  name     = "default"
  role_arn = var.config_role_arn
}

resource "aws_config_delivery_channel" "channel" {
  name           = "default"
  s3_bucket_name = var.bucket_name
  depends_on     = [aws_config_configuration_recorder.recorder]
}

resource "aws_config_config_rule" "required_tags" {
  name = "required-tags"
  source {
    owner             = "AWS"
    source_identifier = "REQUIRED_TAGS"
  }

  input_parameters = jsonencode({
    tag1Key = "Environment"
    tag2Key = "Owner"
  })
}
