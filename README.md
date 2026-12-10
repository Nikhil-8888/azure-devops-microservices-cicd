# Multi-Microservice CI/CD Pipelines with Azure DevOps & ACR

This repository demonstrates modular, path-triggered YAML CI/CD pipelines in **Azure DevOps** using self-hosted Ubuntu build agents, slim non-root Dockerfiles, Trivy image scanning, and **Azure Container Registry (ACR)**.

## Pipeline Architecture

```text
Developer Push (main)
      │
      ├── changes in vote/*   ──► pipelines/vote-ci.yml   ──► Docker Build ──► Trivy Scan ──► ACR (voting-app-vote)
      └── changes in result/* ──► pipelines/result-ci.yml ──► Docker Build ──► ACR (voting-app-result)
```

## Repository Structure

```text
├── pipelines/
│   ├── vote-ci.yml                   # Path-triggered CI pipeline for Python vote service + Trivy scan
│   └── result-ci.yml                 # Path-triggered CI pipeline for Node.js result service
├── vote/
│   └── Dockerfile                    # Non-root Python slim container image
└── scripts/
    └── setup-self-hosted-agent.sh    # Linux VM setup for Azure DevOps agent, Docker permissions & Trivy
```

## Key Engineering Highlights
- **Path-Based Triggers (`trigger: paths: include`):** Isolates microservice builds so code updates in one service never trigger unnecessary builds across unrelated services.
- **Container Security:** Runs container processes as a non-root user (`appuser`) and scans images with Trivy prior to registry push.
- **Self-Hosted Linux Agents:** Automates Ubuntu VM agent provisioning, Docker daemon socket group permissions, and CLI dependencies.
