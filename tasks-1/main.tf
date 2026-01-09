# Networking Module
module "networking" {
  source = "./modules/networking"

  vpc_cidr           = var.vpc_cidr
  availability_zones = var.availability_zones
  environment        = var.environment
}

# Compute Module
module "compute" {
  source = "./modules/compute"

  vpc_id          = module.networking.vpc_id
  subnet_ids      = module.networking.public_subnet_ids
  allowed_ip      = var.allowed_ip
  instance_type   = var.instance_type
  ami_id          = var.ami_id
  ebs_volume_size = var.ebs_volume_size
  environment     = var.environment

  depends_on = [module.networking]
}
