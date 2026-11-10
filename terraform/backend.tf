terraform {
  backend "s3" {
    bucket       = "my-devops-terraform-state-2026"
    key          = "qa-uat/terraform.tfstate"
    region       = "us-east-2"
    encrypt      = true
    use_lockfile = true
  }
}
