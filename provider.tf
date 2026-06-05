provider "aws" {
  region  = "eu-west-3"
  # profile = "default"
}

terraform {
  backend "s3" {
    bucket       = "pet-adoption-state-bucket-one"
    #use_lockfile = false
    key          = "infrastructure/terraform.tfstate"
    region       = "eu-west-3"
    encrypt      = true
    # profile      = "default"
  }
}

provider "vault" {
  address = "https://vault.everythingops.io"
  token   = "hvs.DvtPVogVy6EM2NTUqXF4ifst"
}
