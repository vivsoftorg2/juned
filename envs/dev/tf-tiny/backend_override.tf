terraform {
backend "s3" {
  bucket                      = "tf-state"
  key                         = "enbuild-apps/tf-tiny/terraform.tfstate"
  region                      = "us-east-1"
  endpoints                   = { s3 = "http://seaweedfs.enbuild-system.svc.cluster.local:8333" }
  use_path_style              = true
  skip_credentials_validation = true
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_region_validation      = true
  use_lockfile                = true
}
}
