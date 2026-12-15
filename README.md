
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

## Author

Amos Agboola

AWS Certified | Cloud Engineering | DevOps | Infrastructure Automation
