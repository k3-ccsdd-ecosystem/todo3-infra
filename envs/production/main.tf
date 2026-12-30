module "fe" {
  source = "../../modules/fe"

  name_prefix = local.name_prefix
}

module "network" {
  source = "../../modules/network"

  name_prefix = local.name_prefix
}
