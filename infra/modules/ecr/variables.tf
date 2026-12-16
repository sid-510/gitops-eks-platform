variable "name" {
  description = "Repository name, e.g. demo-app."
  type        = string
}

variable "max_image_count" {
  description = "Keep this many most recent images. Older ones are deleted."
  type        = number
  default     = 30
}

variable "untagged_expiry_days" {
  description = "Delete untagged images (leftover layers from failed pushes) after this many days."
  type        = number
  default     = 7
}

variable "force_delete" {
  description = "Allow terraform destroy to delete the repo even if it still holds images."
  type        = bool
  default     = false
}

variable "tags" {
  type    = map(string)
  default = {}
}