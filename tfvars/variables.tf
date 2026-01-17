variable "instances" {
  description = "List of EC2 instance names to create"
  type        = list(string)
  default     = ["mysql", "backend", "frontend"]
}

variable "environment" {
  
}

variable "project" {
  description = "Project name"
  type        = string
  default     = "expense"
  
}

variable "zone_id" {
  description = "Route53 Hosted Zone ID"
  type        = string
  default     = "Z05477731LS4UONYSEUMJ"  # Replace with your actual Hosted Zone ID
}

variable "domain_name" {
  description = "Domain name for Route53 records"
  type        = string
  default     = " akhildommati.fun "  # Replace with your actual domain name

}

variable "common_tags" {
  description = "Common tags to be applied to all resources"
  type        = map(string)
  default = {
    Owner       = "akhil"
    Environment = "development"
    Project     = "expense"
  }
}