# Resources owned by the jobscan stack. Apply that stack first.
data "terraform_remote_state" "jobscan" {
  backend = "local"

  config = {
    path = var.jobscan_state_path
  }
}

data "aws_caller_identity" "current" {}

data "aws_db_instance" "jobscan" {
  db_instance_identifier = "${var.jobscan_project_name}-${var.environment}"
}

data "aws_s3_bucket" "resumes" {
  bucket = data.terraform_remote_state.jobscan.outputs.resumes_bucket_name
}

data "aws_ecs_cluster" "jobscan" {
  cluster_name = data.terraform_remote_state.jobscan.outputs.ecs_cluster_name
}

data "aws_autoscaling_group" "jobscan" {
  name = data.terraform_remote_state.jobscan.outputs.asg_name
}

data "aws_launch_template" "jobscan" {
  id = data.aws_autoscaling_group.jobscan.launch_template[0].id
}

data "aws_ec2_instance_type" "jobscan" {
  instance_type = data.aws_launch_template.jobscan.instance_type
}

locals {
  name    = "${var.project_name}-${var.environment}"
  db_host = data.aws_db_instance.jobscan.address
  db_port = data.aws_db_instance.jobscan.port
  db_name = data.terraform_remote_state.jobscan.outputs.rds_db_name
}
