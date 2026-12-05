terraform {
  backend "s3" {
    bucket = "bolaji-infra-lab-37-20261205221801492400000001"
    key = "prod/network/terraform.tfstate"
    region = "us-east-1"
    encrypt = true
    use_lockfile = true
  } 
}
