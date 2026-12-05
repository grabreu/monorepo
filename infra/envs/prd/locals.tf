locals {
  suffix = "${var.env}-${var.location_short}"

  tags = {
    app        = var.app_name
    env        = var.env
    repo       = "grabreu/monorepo" # TODO(template): GitHub repository
    managed_by = "terraform"
  }
}
