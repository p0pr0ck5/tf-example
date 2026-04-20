variable "run_id" {
  type = string
}



required_providers {
  random = {
    source  = "hashicorp/random"
    version = "~> 3.5"
  }


}

provider "random" "default" {}





component "component-1" {
  source = "./component-1"

  inputs = {
    run_id = var.run_id
  }

  providers = {
    random = provider.random.default


  }
}


output "component_outputs" {
  type = map(object({
    run_id    = string
    resources = map(string)
  }))
  value = {

    component-1 = component.component-1

  }
}
