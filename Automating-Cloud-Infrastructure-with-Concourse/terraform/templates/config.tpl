{
  "environment": "${environment}",
  "created_at": "${timestamp}",
  "infrastructure": {
    "compute": {
      "instances": 3,
      "type": "t3.medium"
    },
    "networking": {
      "vpc_cidr": "10.0.0.0/16",
      "subnets": ["10.0.1.0/24", "10.0.2.0/24"]
    },
    "storage": {
      "volumes": 2,
      "size_gb": 100
    }
  },
  "status": "provisioned"
}
