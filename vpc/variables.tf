variable "vpc_cidr" {
  description = "VPC CIDR Block"
  type = string
}

variable "subnets" {
  description = "Map of subnets to create"
  type = map(object({
    cidr_block        = string
    availability_zone = string
    public            = bool
  }))
}
variable "tags" {
  description = "Tags to apply to resources"
  type        = map(string)
  default     = {}
}