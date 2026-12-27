# Travel and Tourism Management System MERN
#  MERN Travel & Tourism Application – End-to-End DevOps Project

![DevOps](https://img.shields.io/badge/Domain-DevOps-blue)
![AWS](https://img.shields.io/badge/Cloud-AWS-orange)
![Docker](https://img.shields.io/badge/Container-Docker-blue)
![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-green)
![Monitoring](https://img.shields.io/badge/Monitoring-Prometheus%20%7C%20Grafana-orange)

##  Project Overview

This project demonstrates the end-to-end DevOps implementation of a MERN Stack Travel & Tourism web application.

The main objective is to automate the software development and deployment lifecycle using modern DevOps and cloud technologies.

The application is containerized using Docker and Docker Compose, deployed on AWS EC2, and integrated with a CI/CD pipeline using GitHub Actions.

Terraform is used for Infrastructure as Code (IaC), while Prometheus and Grafana provide infrastructure and application monitoring. Trivy is used for Docker image vulnerability scanning.

The project covers the complete DevOps lifecycle, from source code management to automated deployment, security and monitoring.

##  Project Architecture

```text
                  Developer
                      |
                      v
                 GitHub Repo
                      |
                      v
               GitHub Actions
                      |
                Build & Validate
                      |
                 Docker Build
                      |
                Security Scan
                      |
                      v
                  AWS EC2
                      |
                Docker Compose
                      |
             +--------+--------+
             |                 |
          Frontend           Backend
           React             Node.js
           Nginx             Express
             |                 |
             +--------+--------+
                      |
                 MongoDB Atlas
                      |
              Monitoring Stack
                      |
       +--------------+--------------+
       |              |              |
   Prometheus      Node Exporter   cAdvisor
       |              |              |
       +--------------+--------------+
                      |
                   Grafana
                      |
             Monitoring Dashboard

          Infrastructure Provisioning
                   Terraform
```

##  Technology Stack

| Category | Technologies |
|---|---|
| Frontend | React.js |
| Backend | Node.js, Express.js |
| Database | MongoDB Atlas |
| Version Control | Git, GitHub |
| CI/CD | GitHub Actions |
| Containerization | Docker |
| Container Management | Docker Compose |
| Web Server | Nginx |
| Cloud Platform | AWS |
| Cloud Services | EC2, VPC, IAM, Security Groups |
| Infrastructure as Code | Terraform |
| Operating System | Ubuntu Linux |
| Security Scanning | Trivy, Dependabot |
| Monitoring | Prometheus, Grafana |
| System Monitoring | Node Exporter |
| Container Monitoring | cAdvisor |
| Website Monitoring | Blackbox Exporter |

##  Project Structure

```text
MERN-Travel-Tourism-App/
│
├── backend/
│   └── Backend source code
│
├── client/
│   └── React frontend
│
├── docker/
│   └── nginx/
│       └── default.conf
│
├── monitoring/
│   ├── prometheus/
│   │   ├── prometheus.yml
│   │   └── alert_rules.yml
│   │
│   ├── blackbox/
│   │   └── blackbox.yml
│   │
│   └── alertmanager/
│       └── alertmanager.yml
│
├── terraform/
│   ├── provider.tf
│   ├── main.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── .github/
│   └── workflows/
│       └── ci-cd.yml
│
├── Dockerfile.backend
├── Dockerfile.frontend
├── docker-compose.yml
├── .dockerignore
├── .gitignore
└── README.md
```

##  Prerequisites

Install the following tools before starting:

- Git and GitHub account
- Node.js and npm
- Docker and Docker Compose
- AWS account
- MongoDB Atlas account
- Terraform
- Ubuntu Linux or Windows with WSL

##  Step 1: Clone the Repository

```bash
git clone https://github.com/nishantbaul/Travel-Tourism-App

cd MERN-Travel-Tourism-App
```

##  Step 2: Run Application Locally

Install backend dependencies:

```bash
npm install
```

Install frontend dependencies:

```bash
npm install --prefix client
```

Configure the required environment variables.

Run the application:

```bash
npm run dev
```

Verify that the frontend and backend are working correctly.

##  Step 3: Docker Containerization

The application is containerized using separate Dockerfiles for frontend and backend services.

### Build Docker Images

```bash
docker compose build
```

### Start Containers

```bash
docker compose up -d
```

### Check Running Containers

```bash
docker ps
```

### View Container Logs

```bash
docker compose logs -f
```

### Stop Containers

```bash
docker compose down
```

Docker Compose manages the frontend and backend services through a shared Docker network.

##  Step 4: AWS EC2 Deployment

The application is deployed on an AWS EC2 Ubuntu instance.

### AWS Services Used

- EC2 – Application hosting.
- VPC – Network infrastructure.
- Security Groups – Network access control.
- IAM – Identity and access management.
- MongoDB Atlas – Database hosting.

### Deployment Steps

1. Launch an Ubuntu EC2 instance.
2. Configure the Security Group.
3. Connect to EC2 using SSH.
4. Install Docker and Docker Compose.
5. Clone the GitHub repository.
6. Configure production environment variables.
7. Build and deploy Docker containers.

### Deployment Command

```bash
sudo docker compose up -d --build
```

### Access Application

```text
http://YOUR_EC2_PUBLIC_IP
```

##  Step 5: CI/CD Pipeline Using GitHub Actions

GitHub Actions automates the application build and deployment process.

### CI/CD Workflow

1. Developer pushes code to GitHub.
2. GitHub Actions triggers the pipeline.
3. Source code is checked out.
4. Node.js dependencies are installed.
5. Frontend application is built.
6. Docker images are generated.
7. Docker images are scanned for vulnerabilities.
8. Application is deployed to AWS EC2.
9. Deployment status is verified.

### GitHub Secrets

Configure the following secrets:

| Secret | Description |
|---|---|
| EC2_HOST | AWS EC2 public IP |
| EC2_SSH_KEY | EC2 private SSH key |

Application credentials should be stored securely and never committed to GitHub.

##  Step 6: Infrastructure as Code Using Terraform

Terraform automates AWS infrastructure provisioning.

### Infrastructure Resources

- AWS EC2 instance.
- AWS Security Group.
- Default VPC integration.
- Subnet configuration.

### Terraform Commands

```bash
terraform init

terraform fmt

terraform validate

terraform plan

terraform apply
```

Destroy lab infrastructure when it is no longer required:

```bash
terraform destroy
```

Terraform helps maintain repeatable and automated infrastructure deployments.

##  Step 7: DevSecOps Implementation

Security is integrated into the DevOps lifecycle.

### Security Tools

| Tool | Purpose |
|---|---|
| Trivy | Docker image vulnerability scanning |
| Dependabot | Dependency vulnerability alerts |
| GitHub Secrets | Secure credential management |
| AWS IAM | Access management |
| Security Groups | Network security |

### Trivy Image Scanning

```bash
docker run --rm \
-v /var/run/docker.sock:/var/run/docker.sock \
aquasec/trivy:latest \
image travel-backend
```

The same process can be used to scan the frontend image.

Security scans help identify vulnerabilities before application deployment.

##  Step 8: Monitoring and Observability

Prometheus and Grafana are used to monitor the application and AWS EC2 infrastructure.

### Monitoring Architecture

```text
             AWS EC2 Instance
                    |
        +-----------+-----------+
        |           |           |
    Node Exporter cAdvisor  Blackbox
        |           |           |
        +-----------+-----------+
                    |
                Prometheus
                    |
                 Grafana
                    |
            Monitoring Dashboard
```

### Monitoring Tools

| Tool | Purpose |
|---|---|
| Prometheus | Metrics collection and storage |
| Grafana | Monitoring dashboards |
| Node Exporter | EC2 system metrics |
| cAdvisor | Docker container monitoring |
| Blackbox Exporter | Website uptime monitoring |
| Alertmanager | Alert notification delivery |

### Metrics Monitored

**Infrastructure Monitoring**
- CPU utilization.
- RAM utilization.
- Disk utilization.
- Network traffic.
- System performance.

**Docker Monitoring**
- Container CPU usage.
- Container memory usage.
- Container health.
- Container availability.

**Application Monitoring**
- Frontend availability.
- Backend health endpoint.
- HTTP response status.
- Website uptime.

### Grafana Dashboards

The following dashboards can be imported:

| Dashboard | ID |
|---|---|
| Node Exporter Full | 1860 |
| Docker Container Monitoring | 193 |

### Monitoring Access

Grafana:

```text
http://localhost:3000
```

Prometheus:

```text
http://localhost:9090
```

Use SSH port forwarding or another secured access method to access these services remotely.

### Prometheus Alerting

Alert rules are configured to identify:

- Website downtime.
- High CPU utilization.
- High memory utilization.
- Backend container failures.

Alertmanager can be integrated to deliver email notifications and other alerts.

##  Step 9: Testing and Validation

Validate the complete DevOps implementation.

### Docker Validation

```bash
docker ps

docker compose ps

docker compose logs
```

### AWS Validation

- Verify EC2 instance status.
- Verify Security Group configuration.
- Check application accessibility.
- Verify MongoDB connectivity.

### CI/CD Validation

- Push a new code change.
- Verify GitHub Actions execution.
- Check build status.
- Verify deployment on EC2.

### Monitoring Validation

- Verify Prometheus targets.
- Check Grafana dashboards.
- Monitor CPU and memory utilization.
- Verify Docker container metrics.
- Test website availability alerts.

##  Troubleshooting

| Problem | Possible Solution |
|---|---|
| Docker container not starting | Check Docker logs |
| Application not accessible | Check EC2 Security Groups |
| MongoDB connection error | Verify Atlas connection string and network access |
| GitHub Actions failure | Check workflow logs and SSH secrets |
| Prometheus target DOWN | Verify Docker networking and exporter services |
| Grafana showing no data | Verify Prometheus data source |
| High CPU usage | Inspect system and container resource usage |

##  Project Outcomes

This project provides practical experience with:

- Linux system administration.
- Git and GitHub.
- Docker and Docker Compose.
- CI/CD pipeline implementation.
- AWS cloud deployment.
- Terraform infrastructure automation.
- DevSecOps and vulnerability scanning.
- Prometheus metrics collection.
- Grafana dashboard creation.
- Infrastructure and application monitoring.
- Troubleshooting and deployment automation.

##  Future Enhancements

- Kubernetes deployment using Amazon EKS.
- Helm charts for Kubernetes deployments.
- AWS Application Load Balancer.
- HTTPS configuration using SSL certificates.
- AWS CloudWatch integration.
- Automated deployment rollback.
- GitOps using Argo CD.
- Centralized logging using the ELK Stack.
- Application performance monitoring.

##  Author

**Nishant Baul**

GitHub: https://github.com/nishantbaul/Travel-Tourism-App

##  Original Application Repository

https://github.com/Sanjayng125/MERN-Travel-Tourism-App

---

 If you find this project useful, feel free to explore the repository and share your feedback.

**Built to demonstrate practical End-to-End DevOps and AWS Cloud Engineering skills.**


# Screenshots
![HomePage](https://github.com/Sanjayng125/MERN-Travel-Tourism-App/assets/106653066/504bb803-217d-402a-9087-fed08986d6b1)
![BookPackagePage](https://github.com/Sanjayng125/MERN-Travel-Tourism-App/assets/106653066/9733432f-e462-4eff-819e-66cba510c8b6)

# Admin Panel
![Screenshot (23)](https://github.com/Sanjayng125/MERN-Travel-Tourism-App/assets/106653066/8b4409ab-d8a5-4fd8-bc3d-987667fba72c)
![AddPackageAdminPage](https://github.com/Sanjayng125/MERN-Travel-Tourism-App/assets/106653066/79c05dd8-45f8-477d-801d-6d1432e042fe)
![AllPaymentsAdminPage](https://github.com/Sanjayng125/MERN-Travel-Tourism-App/assets/106653066/de0963bf-3f1b-47c4-ab0f-bbae33371150)

# .ENV
MONGO_URL=your_mongo_url<br/>
JWT_SECRET=secret<br/>
BRAINTREE_MERCHANT_ID=your_braintree_id<br/>
BRAINTREE_PUBLIC_KEY=your_braintree_public_key<br/>
BRAINTREE_PRIVATE_KEY=your_braintree_private_key<br/>
NODE_ENV_CUSTOM=devolopment/production<br/>
SERVER_URL=your_server_url
