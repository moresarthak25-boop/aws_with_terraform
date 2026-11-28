module "launch_template" {

  source = "../../../../modules/compute/lt"

  environment  = var.environment
  project_name = var.project_name

  instance_type = var.instance_type
  key_name      = var.key_name

  aws_region = var.aws_region

  # TEMPORARY VALUE
  ec2_security_group_id = data.terraform_remote_state.sg_backend.outputs.sg_id
}