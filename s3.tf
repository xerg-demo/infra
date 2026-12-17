resource "aws_s3_bucket" "receipts" {
  bucket = "larkfield-receipts"
}

resource "aws_s3_bucket_public_access_block" "receipts" {
  bucket                  = aws_s3_bucket.receipts.id
  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Nightly CSV exports for the finance team. Nothing in the app repos reads or writes this bucket.
resource "aws_s3_bucket" "exports" {
  bucket = "larkfield-exports"
}
