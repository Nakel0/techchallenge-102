In README.md, include:
Prereqs
AWS account, IAM permissions
Terraform, AWS CLI, kubectl, helm, Docker
Jenkins server requirements
Provision Infrastructure (Terraform)
cd terraform
terraform init
terraform apply
aws eks update-kubeconfig --region us-east-1 --name tc2-eks
kubectl get nodes
Install controllers
AWS Load Balancer Controller (ALB)
Metrics Server (required for HPA)
Cluster Autoscaler (required for node scaling)
Build & Push (manual test)
aws ecr create-repository --repository-name tc2-hello-world
docker build -t tc2-hello-world:local -f docker/Dockerfile .
# tag & push...
Deploy via Helm (manual test)
helm upgrade --install hello-world helm/hello-world \
  --set image.repository=<ECR_URI> \
  --set image.tag=latest
kubectl get pods
kubectl get ingress
CI/CD via Jenkins
Create pipeline job pointed to repo
Add AWS credentials to Jenkins
Run build → show pipeline success screenshot(s)
Verification / Evidence
Screenshot: EKS nodes scaling (1 → 4)
Screenshot: HPA showing targets/replicas
Screenshot: Jenkins pipeline stages successful
Final deployed URL (ALB DNS)
Explain your Terraform + Jenkins
Terraform: VPC, EKS, NodeGroup min/desired/max, t3.small, IRSA enabled
Jenkins: build, login ECR, push, helm deploy
9) Quick “teach it” explanation (what you say to your mentor)
Docker packages the app + dependencies into a portable image.
ECR stores that image securely in AWS.
Terraform creates the Kubernetes platform (EKS) and the autoscaling node group (1–4 nodes).
Helm deploys the app into EKS using templated Kubernetes manifests.
ALB Ingress exposes the app publicly with an AWS Application Load Balancer.
HPA scales pods when CPU or memory > 50%.
Cluster Autoscaler adds nodes when pods can’t be scheduled (e.g., demand grows).