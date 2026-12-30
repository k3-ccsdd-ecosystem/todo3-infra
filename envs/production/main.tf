module "fe" {
  source = "../../modules/fe"

  name_prefix = local.name_prefix
}

module "network" {
  source = "../../modules/network"

  name_prefix = local.name_prefix
}

module "be" {
  source = "../../modules/be"

  name_prefix = local.name_prefix
  vpc_id      = module.network.vpc_id
  subnet_id   = module.network.subnet_id

  # BE が許可する送り元（FE の URL）。FE の配信の URL を渡す
  cors_origin = "https://${module.fe.distribution_domain_name}"
}
