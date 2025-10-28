variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "vpc_cidr" {
  default = "10.0.0.0/0"
}

variable "enable_dns-hostname" {
  default = true
}

# Optinal
variable "common_tags" {
  default = {}
}

variable "vpc_tags" {
  default = {}
}

variable "igw_tags" {
  default = {}
}

# Public Subnet
variable "public_subnet_cidrs" {
  type = list(string)
  validation {
    condition     = length(var.public_subnet_cidrs) == 2
    error_message = "please provide 2 valid public subnet CIDR"
  }
}

variable "public_subnet_cidrs_tags" {
  default = {}

}

# Private subnet 
variable "private_subnet_cidrs" {
  type = list(string)
  validation {
    condition     = length(var.private_subnet_cidrs) == 2
    error_message = "please provide 2 valid private subnet CIDR"
  }
}

variable "private_subnet_cidrs_tags" {
  default = {}

}


# Database subnet 
variable "database_subnet_cidrs" {
  type = list(string)
  validation {
    condition     = length(var.database_subnet_cidrs) == 2
    error_message = "please provide 2 valid database subnet CIDR"
  }
}

variable "database_subnet_cidrs_tags" {
  default = {}

}

variable "db_subnet_group_tag" {
  default = {}

}

variable "nat_gatway_tag" {
  default = {}
}
variable "el_ip_tag" {
  default = {}
}

# Route Table Variables

variable "public_route_table_tags" {
  default = {}
}

variable "private_route_table_tags" {
  default = {}
}
variable "database_route_table_tags" {
  default = {}
}
