
variable "gcp_project_id" {
  type    = string
  default = "iowa-link"
}

variable "gcp_region" {
  type    = string
  default = "us-central1"
}
variable "gcp_zone" {
  type    = string
  default = "us-central1-f"
}
# Students provide these
variable "nihonmachi_vpc_cidr" {
  type    = string
  default = "10.250.0.0/16"
}

variable "nihonmachi_subnet_cidr" {
  type    = string
  default = "10.250.1.0/24"
}
variable "nihonmachi_subnet_cidr2" {
  type    = string
  default = "10.250.2.0/24"
}


# Who is allowed to access the NY private URL (VPN/TGW subnets)
variable "allowed_vpn_cidrs" {
  type    = list(string)
  default = ["10.200.0.0/16", "10.100.0.0/16"] # students: add AWS Tokyo VPC CIDR, corp VPN CIDR, etc.
}

# Tokyo RDS endpoint (private resolvable/reachable over VPN)
variable "tokyo_rds_host" {
  type    = string
  default = "terraform-20260207200006533500000002.c1o4ykyoarkz.ap-northeast-1.rds.amazonaws.com"
}

variable "tokyo_rds_port" {
  type    = number
  default = 3306
}

# DB user is OK to store as plain var; password should not be in TF state (use Secret Manager)
variable "tokyo_rds_user" {
  type    = string
  default = "admin"
}

# Secret name holding DB password (created outside TF or by TF—your choice)
variable "db_password_secret_name" {
  type    = string
  default = "k_VFRFbWTdcZvnVs"
}