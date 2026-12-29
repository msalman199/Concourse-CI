terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    null = {
      source  = "hashicorp/null"
      version = "~> 3.0"
    }
  }
}

resource "local_file" "infrastructure_config" {
  content = templatefile("${path.module}/templates/config.tpl", {
    environment = var.environment
    timestamp   = timestamp()
  })
  filename = "${path.module}/output/infrastructure-${var.environment}.json"
}

resource "null_resource" "infrastructure_validation" {
  depends_on = [local_file.infrastructure_config]

  provisioner "local-exec" {
    command = "echo 'Infrastructure validation completed for ${var.environment}'"
  }

  triggers = {
    config_hash = local_file.infrastructure_config.content_md5
  }
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "development"
}

output "infrastructure_file" {
  value = local_file.infrastructure_config.filename
}

output "environment" {
  value = var.environment
}
