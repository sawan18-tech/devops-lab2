# Lab 2 — DevOps Project

A production-ready DevOps project demonstrating containerization, Kubernetes orchestration, CI/CD automation, infrastructure-as-code, observability, and security best practices.

## 📁 Project Structure

```
Lab_2_DevOps/
├── app/                   # Flask application
│   ├── app.py             # Application source code
│   ├── requirements.txt   # Python dependencies
│   ├── Dockerfile         # Multi-stage Docker build
│   └── .dockerignore
├── k8s/                   # Kubernetes manifests
│   ├── deployment.yaml    # App deployment with health probes & security context
│   ├── service.yaml       # ClusterIP service
│   ├── ingress.yaml       # NGINX ingress with TLS
│   ├── hpa.yaml           # Horizontal Pod Autoscaler
│   └── networkpolicy.yaml # Network isolation policy
├── terraform/             # Infrastructure as Code (AWS EKS)
│   ├── main.tf            # Provider & backend config
│   ├── variables.tf       # Input variables
│   ├── resources.tf       # VPC, EKS, ECR, IAM resources
│   └── outputs.tf         # Output values
├── monitoring/            # Observability stack
│   ├── prometheus.yaml    # Prometheus + alerting rules
│   └── grafana.yaml       # Grafana + datasource provisioning
├── logging/               # Centralized logging (EFK stack)
│   ├── fluentd.yaml       # Fluentd DaemonSet log collector
│   └── elasticsearch-kibana.yaml
├── security/
│   └── security-policies.yaml  # RBAC, PDB, OPA Gatekeeper
├── scripts/
│   ├── deploy.sh          # Build, push & deploy script
│   ├── rollback.sh        # Kubernetes rollback script
│   └── health-check.sh   # Health verification script
├── tests/
│   ├── test_app.py        # pytest unit tests
│   └── integration-test.sh
└── .github/
    └── workflows/
        └── ci-cd.yml      # GitHub Actions CI/CD pipeline
```

## 🚀 Quick Start

### 1. Run the App Locally

```bash
cd app
pip install -r requirements.txt
python app.py
# App available at http://localhost:5000
```

### 2. Build & Run with Docker

```bash
docker build -t lab2-app:latest ./app
docker run -p 5000:5000 lab2-app:latest
```

### 3. Deploy to Kubernetes

```bash
# Apply all manifests
kubectl apply -f k8s/

# Verify rollout
kubectl rollout status deployment/lab2-app
```

### 4. Run Unit Tests

```bash
pip install pytest pytest-cov
pytest tests/test_app.py -v --cov=app
```

### 5. Run Integration Tests

```bash
BASE_URL=http://localhost:5000 bash tests/integration-test.sh
```

## ☁️ Infrastructure Provisioning (Terraform)

```bash
cd terraform
terraform init
terraform plan -var="environment=dev"
terraform apply -var="environment=dev"
```

## 📊 Monitoring

| Component   | Port | Purpose                  |
|-------------|------|--------------------------|
| Prometheus  | 9090 | Metrics collection       |
| Grafana     | 3000 | Dashboards & alerts      |
| Alertmanager| 9093 | Alert routing            |

## 📋 Logging (EFK Stack)

| Component     | Port | Purpose             |
|---------------|------|---------------------|
| Elasticsearch | 9200 | Log storage & search|
| Kibana        | 5601 | Log visualization   |
| Fluentd       | —    | Log collection (DaemonSet) |

## 🔒 Security Features

- Non-root container execution
- Read-only root filesystem
- Dropped Linux capabilities
- Kubernetes RBAC roles & service accounts
- Network policies for pod isolation
- Pod Disruption Budgets
- OPA Gatekeeper constraint templates
- Image vulnerability scanning (Trivy)
- Immutable ECR image tags

## ⚙️ CI/CD Pipeline

The GitHub Actions pipeline (`ci-cd.yml`) runs:
1. **Lint & Test** — flake8 + pytest with coverage
2. **Security Scan** — Trivy filesystem scan → GitHub Security tab
3. **Build & Push** — Multi-stage Docker build → GHCR
4. **Image Scan** — Trivy image scan (blocks on CRITICAL)
5. **Deploy** — `kubectl apply` + rollout verification
