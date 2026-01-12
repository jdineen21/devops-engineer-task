# Flatten the map variable envs into a list of instances to make it easier to use with foreach
locals {
  instances = flatten([
    for env, cfg in var.envs : [
      for i in range(cfg.instance_count) : {
        name          = "web${i}_${env}"
        env           = env
        instance_type = cfg.instance_type
        tags          = cfg.tags
      }
    ]
  ])
}
