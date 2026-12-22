#timestamp function
/*
output "time" {
  value = timestamp()
}

#try command

locals {
  subnets = {
    subnet1 = "192.168.1.0/24"
    subnet2 = "192.168.2.0/24"
  }
}

output "exist-subnet" {
  value = try(local.subnets.subnet3, local.subnets.subnet1)
}

#coalesce command

locals {
  subnets1 = {
    subnet1 = null
    subnet2 = "192.168.2.0/24"
    subnet3 = null
  }
}

output "final" {
  value = coalesce(local.subnets1.subnet1, local.subnets1.subnet2, local.subnets1.subnet3)
}

#merge funtion
locals {
  subnets2 = {
    subnet1 = null
    subnet2 = "192.168.2.0/24"
    subnet3 = "192.168.3.0/24"
  }

  new-subnets = {
    subnet4 = "192.168.4.0/24"
  }
}

output "final-merge" {
  value = merge(local.subnets2, local.new-subnets)
}

#lookup funtion

locals {
  subnets5 = {
    subnet1 = null
    subnet2 = "192.168.2.0/24"
    subnet3 = "192.168.3.0/24"
  }
}

output "subnet09" {
  value = lookup(local.subnets5, "subnet2", "subnet3")
}

#conditional Expression

locals {
  a = 5
  b = 5
  c = 10
}

output "result" {
  value = local.a >= local.c ? "its_true" : "its_false"
}

locals {
  vm_size = var.environment == "dev" ? "Standard_D2s_v3" : "Standard_B2s"
}
*/

#############

locals {
  tags = {
    DeploymentDate = timestamp()
    Environment    = var.environment
    sensitivity    = var.environment == "prd" ? "high" : var.environment == "dev" ? "medium" : var.environment == "sit" ? "low" : "nothing"
  }
}


#conditional expression with count loop

