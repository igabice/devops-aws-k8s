# DevOps Tasks Repository

This repository contains solutions for two DevOps tasks demonstrating infrastructure provisioning and application deployment.

## Task 1: Infrastructure Provisioning with Terraform

Located in `tasks-1/`, this task provides a modular Terraform setup for AWS infrastructure:

- **Modules**:
  - `compute/`: Handles EC2 instances and related compute resources.
  - `networking/`: Manages VPC, subnets, security groups, and networking components.
- **Main Configuration**: Orchestrates the modules in `main.tf`, with variables, outputs, and providers defined.
- **Purpose**: Demonstrates Infrastructure as Code (IaC) best practices with reusable modules for high availability(multi-AZ) and scalable AWS deployments.

### AWS Configuration

Configure AWS credentials before running Terraform commands. Use one of the following methods:

- **Environment Variables**:

  ```bash
  export AWS_ACCESS_KEY_ID="your-access-key"
  export AWS_SECRET_ACCESS_KEY="your-secret-key"
  export AWS_DEFAULT_REGION="us-east-1"
  ```

- **AWS CLI**: Run `aws configure` to set up credentials.

- **Shared Credentials File**: Place credentials in `~/.aws/credentials`.

To use: Initialize with `terraform init`, plan with `terraform plan`, and apply with `terraform apply`.
To destroy: `terraform destroy`. (destroys all resources)

## Task 2: Kubernetes Application Deployment

Located in `tasks-2/`, this task sets up a production-ready Kubernetes deployment for a "Hello World" application:

- **Resources**:
  - Namespace for isolation.
  - ConfigMap for static web content.
  - Deployment with two containers (busybox for logging, nginx for serving).
  - Service, Ingress (IP-restricted), and HPA for autoscaling.
- **Security**: Namespace isolation, IP whitelisting via ingress, resource limits, and health probes.
- **Prerequisites**: Requires ingress-nginx controller and metrics-server

## Prerequisites

Before deploying, ensure the following components are installed in your cluster:

### Install Ingress-Nginx Controller

```bash
kubectl apply -f https://raw.githubusercontent.com/kubernetes/ingress-nginx/controller-v1.8.1/deploy/static/provider/cloud/deploy.yaml
```

Wait for the ingress-nginx pods to be ready:

```bash
kubectl wait --namespace ingress-nginx \
  --for=condition=ready pod \
  --selector=app.kubernetes.io/component=controller \
  --timeout=120s
```

### Install Metrics Server

Required for HPA to function:

```bash
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/latest/download/components.yaml
```

Verify metrics server is running:

```bash
kubectl get deployment metrics-server -n kube-system

kubectl top pods -n production # view resource usage
```

To deploy: `kubectl apply -f tasks-2/` after installing prerequisites.

Both tasks emphasize separation of concerns, security, and production best practices.
