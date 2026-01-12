# Here is where you set per env settings, this creates what is below plus automatically adds a security group to the public vpc per env
# This is set this way to make it clear any differences between dev and prod but still allow you to make them differ for testing, development or adding new instances etc
envs = {
  dev = {
    instances = {
      ami_id         = "ami-0500f74cc2b89fb6b"
      instance_type  = "t3.micro"
      instance_count = 3
    }
  }
  prod = {
    instances = {
      ami_id         = "ami-0500f74cc2b89fb6b"
      instance_type  = "t3.large"
      instance_count = 3
    }
  }
}
