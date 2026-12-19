# Existing Azure DevOps OIDC identity provider

locals {
  azdo_issuer = "vstoken.dev.azure.com/0e1608a8-0821-4a5c-bbc7-57db9bfbfdc2"

  azdo_deployment_subject = "sc://amos-cloud/DeployGuard/deployguard-eks-oidc"
}

data "aws_iam_openid_connect_provider" "azure_devops_deployment" {
  url = "https://${local.azdo_issuer}"
}

# Dedicated Azure DevOps EKS deployment role

resource "aws_iam_role" "azure_devops_eks" {
  name = "DeployGuardAzureDevOpsEKSRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"

      Principal = {
        Federated = data.aws_iam_openid_connect_provider.azure_devops_deployment.arn
      }

      Action = "sts:AssumeRoleWithWebIdentity"

      Condition = {
        StringEquals = {
          "${local.azdo_issuer}:aud" = "api://AzureADTokenExchange"
          "${local.azdo_issuer}:sub" = local.azdo_deployment_subject
        }
      }
    }]
  })
}

# Least-privilege AWS permissions

resource "aws_iam_role_policy" "azure_devops_eks" {
  name = "DeployGuardEKSDeploymentPolicy"
  role = aws_iam_role.azure_devops_eks.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "eks:DescribeCluster"
      Resource = aws_eks_cluster.main.arn
    }]
  })
}

# Map the deployment role to a Kubernetes group

resource "aws_eks_access_entry" "azure_devops" {
  cluster_name      = aws_eks_cluster.main.name
  principal_arn     = aws_iam_role.azure_devops_eks.arn
  kubernetes_groups = ["deployguard-deployers"]
  type              = "STANDARD"
}

# Deployment role output

output "azure_devops_eks_role_arn" {
  description = "IAM role ARN for Azure DevOps EKS deployment"
  value       = aws_iam_role.azure_devops_eks.arn
}