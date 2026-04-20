terraform {
  required_providers {

    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }

  }
}

variable "run_id" {
  type = string
}





output "run_id" {
  value = var.run_id
}

output "resources" {
  value = {

  }
}
