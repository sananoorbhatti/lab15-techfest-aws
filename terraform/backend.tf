terraform {
  backend "s3" {
    bucket       = "lab15-techfest-tfstate-d6ad856d"
    key          = "techfest/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}
