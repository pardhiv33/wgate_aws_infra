provider "aws" {
  region = var.region
}

module "vpc" {
  source = "../../modules/vpc"
  cidr_block = var.vpc_cidr
}

module "security" {
  source = "../../modules/security"
  vpc_id = module.vpc.vpc_id
}

module "kms" {
  source = "../../modules/kms"
}

module "secrets" {
  source = "../../modules/secrets"
}

module "alb" {
  source = "../../modules/alb"
  vpc_id = module.vpc.vpc_id
  public_subnets = module.vpc.public_subnets
  alb_sg = module.security.alb_sg

  waf_arn = module.waf.web_acl_arn
}
module "iam" {
  source = "../../modules/iam"
}

module "ecs" {
  source = "../../modules/ecs"

  subnets = module.vpc.private_subnets
  ecs_sg  = module.security.ecs_sg

  acs_tg     = module.alb.acs_tg
  bengine_tg = module.alb.bengine_tg
  risk_tg    = module.alb.risk_tg

  execution_role = module.iam.execution_role_arn
}

module "rds" {
  source = "../../modules/rds"

  db_name = var.db_name
  db_sg   = module.security.db_sg
  kms_key = module.kms.kms_key
}

module "redis" {
  source = "../../modules/redis"
}
module "waf" {
  source = "../../modules/waf"
}

module "logging" {
  source = "../../modules/logging"
}
