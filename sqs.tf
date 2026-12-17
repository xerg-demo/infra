resource "aws_sqs_queue" "fulfillment_dlq" {
  name = "larkfield-fulfillment-dlq"
}

resource "aws_sqs_queue" "fulfillment" {
  name                       = "larkfield-fulfillment"
  visibility_timeout_seconds = 120
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.fulfillment_dlq.arn
    maxReceiveCount     = 5
  })
}
