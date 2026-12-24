terraform {
  backend "s3" {
    bucket       = "rizwan4641-terraform-state"
    key          = "eks/rizwan-cluster/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}  