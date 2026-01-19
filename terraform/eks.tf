module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 20.8"

  cluster_name    = "${var.project}-eks"
  cluster_version = "1.30"
  vpc_id          = aws_vpc.this.id
  subnet_ids      = aws_subnet.public[*].id

  cluster_endpoint_public_access  = true
  cluster_endpoint_private_access = true


  enable_irsa = true


  access_entries = {
    admin = {
      principal_arn = "arn:aws:iam::307946671203:user/s3-access"

      policy_associations = {
        admin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }



  eks_managed_node_groups = {
    main = {
      name           = "${var.project}-ng"
      instance_types = ["t3.medium"]

      min_size     = 1
      desired_size = 1
      max_size     = 4

      # Helpful for Cluster Autoscaler discovery
      tags = {
        "k8s.io/cluster-autoscaler/enabled"              = "true"
        "k8s.io/cluster-autoscaler/${var.project}-eks"   = "owned"
      }
    }
  }
}