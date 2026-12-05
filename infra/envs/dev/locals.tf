locals {
  suffix = "${var.env}-${var.location_short}"

  tags = {
    app        = var.app_name
    env        = var.env
    repo       = "grabreu/monorepo" # TODO: GitHub repository
    managed_by = "terraform"
  }
}
