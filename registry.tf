resource "aws_ecr_repository" "backend" {
  name                 = "agency-app-backend"
  image_tag_mutability = "MUTABLE"
  force_delete         = true # Allows destroying repo even if it has images
}

resource "aws_ecr_repository" "frontend" {
  name                 = "agency-app-frontend"
  image_tag_mutability = "MUTABLE"
  force_delete         = true
}
