terraform {
  backend "s3" {
    bucket       = "navitha-k3s-terraform-state-808122334159-ap-south-2"
    key          = "portfolio/k3s/terraform.tfstate"
    region       = "ap-south-2"
    encrypt      = true
    use_lockfile = true
  }
}
