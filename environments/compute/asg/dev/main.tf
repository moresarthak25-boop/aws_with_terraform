module "asg" {

  source = "../../../../modules/compute/asg"

  environment  = var.environment
  project_name = var.project_name

  launch_template_id = data.terraform_remote_state.launch_template_backend.outputs.launch_template_id

  launch_template_latest_version = data.terraform_remote_state.launch_template_backend.outputs.launch_template_latest_version

  private_subnet_ids = data.terraform_remote_state.vpc_backend.outputs.private_subnet_ids

  target_group_arn = data.terraform_remote_state.tg_backend.outputs.target_group_arn

  aws_region = var.aws_region
}