module "target_group" {

  source = "../../../../modules/compute/tg"

  environment  = var.environment
  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc_backend.outputs.vpc_id

  aws_region = var.aws_region
}