resource "aws_ecr_repository" "orders_api" {
  name = "larkfield/orders-api"
}

resource "aws_ecr_repository" "fulfillment_worker" {
  name = "larkfield/fulfillment-worker"
}
