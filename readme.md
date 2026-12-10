##Github Action

**Q>How do you automate the creation and configuration of a GitHub Actions self-hosted runner using Terraform and GitHub Actions?**

**Answer:**

We can automate the creation of a self-hosted runner using Terraform and a shell script.
First, we create Terraform files where we define the resources needed for the runner, such as an EC2 instance, IAM role and security group. We also write an installation script and configure it in EC2 User Data.
When the EC2 instance starts, the script runs automatically and installs all the required tools, like Git, Terraform, Docker, AWS CLI, kubectl and Helm.
After that, it fetches the GitHub credential from AWS Secrets Manager, generates a temporary registration token and connects the EC2 instance to our GitHub repository as a self-hosted runner.
To run Terraform, we create a GitHub Actions workflow. Here, we use the built-in GitHub-hosted runner because our self-hosted runner doesn't exist yet. It runs Terraform init, plan and apply to create and configure the EC2 instance.

Once our self-hosted runner is Online, we can use it to run our actual application CI/CD pipelines.
