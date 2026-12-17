# infra

Terraform for Larkfield Coffee's AWS account: the ECS cluster and services, the orders database, the fulfillment queue and the S3 buckets.

> Larkfield Coffee is a fictional company. This repo is part of a demo organization used to show how [Xerg](https://xerg.ai) builds a graph of what a team builds and runs.

| File | What it defines |
|---|---|
| `ecs.tf` | Cluster `larkfield`, services `larkfield-orders-api` and `larkfield-fulfillment-worker` |
| `rds.tf` | Postgres instance `larkfield-orders` |
| `sqs.tf` | Queue `larkfield-fulfillment` and its dead-letter queue |
| `s3.tf` | Buckets `larkfield-receipts` and `larkfield-exports` |
| `ecr.tf` | Image repositories for the two services |
| `iam.tf` | Task roles and the GitHub deploy role |

Owned by the platform team. Plans run on every pull request.
