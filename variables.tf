variable "envs" {
  type = map(object({
    ami            = string
    instance_type  = string
    instance_count = number
    tags           = map(string)
  }))
}
