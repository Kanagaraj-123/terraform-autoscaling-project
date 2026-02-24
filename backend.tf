terraform {
  backend "s3" {
    bucket         = "srk-terraform-state-12345"
    key            = "autoscaling-project/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
