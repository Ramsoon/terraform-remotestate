data "terraform_remote_state" "first-steps" {
  backend = "remote"

  config = {
    bucket = "terraform-sadiqte3523"
    key = "first-steps"
    region = "us-east-1"
  }
}

locals {
  vpc_id = data.terraform_remote_state.first-steps.outputs.vpc_id
}
output "vpc_id" {
  value = local.vpc_id
}