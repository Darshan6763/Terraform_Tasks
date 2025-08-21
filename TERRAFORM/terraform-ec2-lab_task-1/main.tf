provider "aws" {
  region = "eu-north-1"
}

# Create bucket
resource "aws_s3_bucket" "my_bucket" {
  bucket = "my-unique-bucket-darshan-2025"   # must be globally unique
  tags = {
    Name = "MyBucket"
  }
}

# Attach ACL separately
resource "aws_s3_bucket_acl" "my_bucket_acl" {
  bucket = aws_s3_bucket.my_bucket.id
  acl    = "private"
}




