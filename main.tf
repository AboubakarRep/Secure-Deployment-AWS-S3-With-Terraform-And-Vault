# Création du bucket S3
resource "aws_s3_bucket" "mon_bucket" {
  bucket = var.bucket_name
  
  tags = {
    Environment = var.environment
    ManagedBy   = "Terraform"
    SecuredBy   = "Vault"
  }
}

# Configuration du versioning
resource "aws_s3_bucket_versioning" "versioning" {
  bucket = aws_s3_bucket.mon_bucket.id
  
  versioning_configuration {
    status = var.enable_versioning ? "Enabled" : "Disabled"
  }
}

# Blocage de l'accès public
resource "aws_s3_bucket_public_access_block" "block_public" {
  bucket = aws_s3_bucket.mon_bucket.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# Chiffrement des données
resource "aws_s3_bucket_server_side_encryption_configuration" "encryption" {
  bucket = aws_s3_bucket.mon_bucket.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

# Politique de bucket (optionnel)
resource "aws_s3_bucket_policy" "bucket_policy" {
  bucket = aws_s3_bucket.mon_bucket.id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Deny"
        Principal = "*"
        Action = "s3:*"
        Resource = [
          aws_s3_bucket.mon_bucket.arn,
          "${aws_s3_bucket.mon_bucket.arn}/*"
        ]
        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })
}