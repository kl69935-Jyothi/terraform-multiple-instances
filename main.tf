provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "web" {
  count         = 3
  ami           = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI for us-east-1
  instance_type = "t3.micro"

  tags = {
    Name = "Terraform-Instance-${count.index}"
  }
}

# ========================================
# PART 2: Using for_each to create instances
# ========================================

# Map of instance names -> instance types
variable "instances" {
  type = map(string)
  default = {
    web1 = "t3.micro"
    web2 = "t3.micro"
    web3 = "t3.micro"
  }
}

# Create instances dynamically with different types
resource "aws_instance" "web_each" {
  for_each      = var.instances
  ami           = "ami-0c02fb55956c7d316"  # same AMI as above
  instance_type = each.value

  tags = {
    Name = each.key
    Mode = "for_each"
  }
}

# Handy outputs for screenshots
output "each_instance_ids" {
  value = { for k, v in aws_instance.web_each : k => v.id }
}
output "each_public_ips" {
  value = { for k, v in aws_instance.web_each : k => v.public_ip }
}
