resource "aws_ecs_cluster" "main" {
  name = "larkfield"
}

resource "aws_ecs_task_definition" "orders_api" {
  family                   = "larkfield-orders-api"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 512
  memory                   = 1024
  task_role_arn            = aws_iam_role.orders_api_task.arn
  execution_role_arn       = aws_iam_role.ecs_execution.arn
  container_definitions = jsonencode([{
    name         = "orders-api"
    image        = "${aws_ecr_repository.orders_api.repository_url}:${var.orders_api_image_tag}"
    portMappings = [{ containerPort = 8080 }]
    environment = [
      { name = "FULFILLMENT_QUEUE_URL", value = aws_sqs_queue.fulfillment.url },
      { name = "AWS_REGION", value = var.region },
    ]
  }])
}

resource "aws_ecs_service" "orders_api" {
  name            = "larkfield-orders-api"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.orders_api.arn
  desired_count   = 2
  launch_type     = "FARGATE"
  network_configuration {
    subnets = var.private_subnet_ids
  }
}

resource "aws_ecs_task_definition" "fulfillment_worker" {
  family                   = "larkfield-fulfillment-worker"
  requires_compatibilities = ["FARGATE"]
  network_mode             = "awsvpc"
  cpu                      = 256
  memory                   = 512
  task_role_arn            = aws_iam_role.worker_task.arn
  execution_role_arn       = aws_iam_role.ecs_execution.arn
  container_definitions = jsonencode([{
    name  = "fulfillment-worker"
    image = "${aws_ecr_repository.fulfillment_worker.repository_url}:${var.fulfillment_worker_image_tag}"
    environment = [
      { name = "FULFILLMENT_QUEUE_URL", value = aws_sqs_queue.fulfillment.url },
      { name = "RECEIPTS_BUCKET", value = aws_s3_bucket.receipts.bucket },
      { name = "AWS_REGION", value = var.region },
    ]
  }])
}

resource "aws_ecs_service" "fulfillment_worker" {
  name            = "larkfield-fulfillment-worker"
  cluster         = aws_ecs_cluster.main.id
  task_definition = aws_ecs_task_definition.fulfillment_worker.arn
  desired_count   = 1
  launch_type     = "FARGATE"
  network_configuration {
    subnets = var.private_subnet_ids
  }
}
