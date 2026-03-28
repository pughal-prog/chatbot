# AI-Driven Chatbot Platform with Full DevOps Pipeline

## Objective
Scalable chatbot platform integrating AWS Lex, Node.js backend, React frontend,
Docker, Jenkins CI/CD, Terraform EKS provisioning, and Kubernetes deployment.

## Architecture
```
User → React Frontend → Node.js Backend → AWS Lex (AI)
                                        → MongoDB (DB)
Backend → Docker → Jenkins CI/CD → Terraform EKS → Kubernetes
                                                  → CloudWatch Monitoring
```

## Tech Stack
| Layer        | Technology                        |
|--------------|-----------------------------------|
| Frontend     | React.js                          |
| Backend      | Node.js + Express                 |
| AI Chatbot   | AWS Lex + Lambda                  |
| Database     | MongoDB                           |
| Container    | Docker + Docker Compose           |
| CI/CD        | Jenkins + SonarQube + Trivy       |
| Infra        | Terraform + AWS EKS               |
| Orchestration| Kubernetes                        |
| Monitoring   | AWS CloudWatch                    |

## Branching Strategy
- `main` → production ready code
- `dev` → development branch
- `feature/*` → individual features

## Team Members
- Member 1: Backend + Docker + Terraform
- Member 2: Frontend + Kubernetes + Monitoring

## How to Run Locally
```bash
# Clone repo
git clone <repo-url>
cd chatbot

# Install backend
cd backend && npm install
node server.js

# Install frontend
cd ../frontend && npm install
npm start
```

## Deployment
- Docker Hub: `<your-dockerhub>/chatbot-backend`
- Live URL: `<your-eks-ingress-url>`
