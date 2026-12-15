
# DeployGuard

DeployGuard is a cloud-native application health-monitoring project designed to demonstrate practical DevOps, Cloud Engineering and infrastructure automation skills.

## Project Objectives

- Develop a lightweight Python REST API.
- Implement automated application testing.
- Containerise the application using Docker.
- Deploy and manage workloads using Kubernetes.
- Provision AWS infrastructure using Terraform.
- Automate software delivery using Azure DevOps.
- Implement application health monitoring.

## Technology Stack

| Technology | Purpose |
|---|---|
| Python | Application development |
| Docker | Containerisation |
| Kubernetes | Container orchestration |
| Terraform | Infrastructure as Code |
| AWS | Cloud infrastructure |
| Azure DevOps | CI/CD automation |
| GitHub | Version control |

## API Endpoints

| Endpoint | Description |
|---|---|
| / | Application information |
| /healthz | Application health check |
| /readyz | Application readiness check |
| /metrics | Application uptime metrics |

## Run Locally

```bash
python3 -m app.server
```

## Run Automated Tests

```bash
python3 -m unittest discover -s tests -v
```

## Project Status

- [x] GitHub repository setup
- [x] Python API development
- [x] Automated API testing
- [ ] Docker containerisation
- [ ] Kubernetes deployment
- [ ] Terraform infrastructure
- [ ] Azure DevOps CI/CD pipeline
- [ ] Advanced application monitoring


## Container Registry

The DeployGuard application is published to GitHub Container Registry with support for AMD64 and ARM64 architectures.

Image: ghcr.io/kvngmuhy94/deployguard:1.0.0

## Docker Deployment

```bash
docker pull ghcr.io/kvngmuhy94/deployguard:1.0.0
docker run -d -p 8080:8080 ghcr.io/kvngmuhy94/deployguard:1.0.0
```

## Container Security

- Lightweight Python base image.
- Non-root container execution.
- Automated container health checks.
- Docker build context optimisation.



## Kubernetes Deployment

DeployGuard runs on Kubernetes using a dedicated namespace and three application replicas.

### Implemented Features

- Declarative Kubernetes deployment
- ClusterIP service
- Horizontal scaling
- Automated pod recovery
- Rolling updates and rollbacks
- Liveness and readiness probes
- CPU and memory resource limits
- Restricted container security context
- Multi-platform container images

### Troubleshooting Experience

Diagnosed and resolved ImagePullBackOff during deployment, restoring successful container image retrieval and pod availability.



## Infrastructure as Code

Terraform configurations define AWS infrastructure in the London region (eu-west-2).

### Infrastructure Components

- Virtual Private Cloud (VPC)
- Two availability zone subnets
- Internet gateway and route tables
- Amazon EKS cluster
- Managed EC2 worker nodes
- Amazon ECR container registry
- IAM roles and policies
- Restricted Kubernetes API access

### Terraform Validation Results

- Configuration validation: Successful
- Resources planned for creation: 16
- Resources modified: 0
- Resources destroyed: 0

Infrastructure has been validated and planned.
Live AWS provisioning is pending to avoid unnecessary costs.


## Author

Amos Agboola

AWS Certified | Cloud Engineering | DevOps | Infrastructure Automation
