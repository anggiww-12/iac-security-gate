
# S3: bucket data (versi aman)
resource "aws_s3_bucket" "data" {
  bucket = "iac-gate-demo-data"
}

# Penanganan K1: enkripsi sisi server
resource "aws_s3_bucket_server_side_encryption_configuration" "data" {
  bucket = aws_s3_bucket.data.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}
