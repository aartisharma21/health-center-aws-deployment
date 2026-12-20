terraform {
  backend "s3" {
    bucket       = "health-center-terraform-state-556071986292"
    key          = "health-center/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
