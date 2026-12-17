variable "region" {
  type    = string
  default = "us-east-1"
}

variable "orders_api_image_tag" {
  type = string
}

variable "fulfillment_worker_image_tag" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}
