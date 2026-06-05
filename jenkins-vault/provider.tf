# create aws provider
provider "aws" {
  region  = var.region
  profile = "default"
}
 
terraform {
  backend "s3" {
    bucket       = "pet-adoption-state-bucket-one"
    #use_lockfile = true
    key          = "vault-jenkins/terraform.tfstate"
    region       = "eu-west-3"
    encrypt      = true
    profile      = "default"
  }
}