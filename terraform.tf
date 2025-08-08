terraform {
  backend "s3" {
    bucket = "terraform-sadiqte3523"
    key = "first-steps"
    region = "us-east-1"

    dynamodb_table = "terraform-locking"
  }
}