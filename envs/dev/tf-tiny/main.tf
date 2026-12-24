# Test module: built-in resources only, so nothing is downloaded or billed.
variable "name" {
  type        = string
  description = "Recorded in state."
}

variable "token" {
  type      = string
  sensitive = true
}

resource "terraform_data" "name" {
  input = var.name
}

resource "terraform_data" "token" {
  input = var.token
}

output "name" {
  value = terraform_data.name.output
}

# Lets a test compare the value that arrived without showing it.
output "token_sha256" {
  value = nonsensitive(sha256(var.token))
}
