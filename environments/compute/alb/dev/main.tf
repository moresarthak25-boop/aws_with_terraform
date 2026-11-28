module "alb" {

  source = "../../../../modules/compute/alb"

  environment = var.environment

  project_name = var.project_name

  vpc_id = data.terraform_remote_state.vpc_backend.outputs.vpc_id


  public_subnet_ids = data.terraform_remote_state.vpc_backend.outputs.public_subnet_ids

  alb_security_group_id = data.terraform_remote_state.sg_backend.outputs.sg_id

  target_group_arn = data.terraform_remote_state.tg_backend.outputs.target_group_arn

  acm_certificate_arn = data.terraform_remote_state.acm_backend.outputs.certificate_arn

  aws_region = var.aws_region
}