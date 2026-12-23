terraform {
  backend "s3" {
    bucket = "-unique-s3-bucket"
    key    = "techfest/terraform.tfstate"
    region = "us-east-1"
  }
}
