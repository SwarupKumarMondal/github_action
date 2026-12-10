
(* We provisions an EC2 instance that acts as a GitHub Actions self-hosted runner. we configure the AMI, instance type, subnet, IAM instance profile, and 
security group. *)

resource "aws_instance" "github_runner" {
  ami                    = var.ami_id
  instance_type          = "t2.medium"
  subnet_id              = var.subnet_id
  iam_instance_profile   = aws_iam_instance_profile.runner.name

  vpc_security_group_ids = [
    aws_security_group.runner.id
  ]


(* The script can then install required tools, download the GitHub Actions runner software, retrieve a temporary registration token securely, and
register the EC2 instance with GitHub. *)

(* Once registration is successful, the runner becomes available to execute our CI/CD pipeline jobs 
This Terraform block creates the EC2 instance, but it does not itself install or register the runner. That work happens inside install-runner.sh.*)

  user_data = templatefile(
    "${path.module}/scripts/install-runner.sh",
    {
      github_owner = var.github_owner
      github_repo  = var.github_repo
      secret_name  = var.github_token_secret
    }
  )

  user_data_replace_on_change = true

  tags = {
    Name        = "github-actions-runner"
    Environment = "production"
  }
}
