resource "aws_ecr_repository" "app" {
  name                 = "${var.project}-hello-world"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}