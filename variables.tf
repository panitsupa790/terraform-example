variable "aws_region" {
  type        = string
  description = "AWS region"
  default     = "ap-southeast-1"
}

variable "project_name" {
  type        = string
  description = "Project name"
  default     = "nodejs-quiz-app"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
  default     = "t2.micro"
}

variable "key_name" {
  type        = string
  description = "Existing EC2 Key Pair name"
}

variable "github_repo" {
  type        = string
  description = "Forked GitHub repo URL"
}

variable "app_dir_name" {
  type        = string
  description = "Folder name after git clone"
}

variable "app_port" {
  type        = number
  description = "Port used by NodeJS app"
  default     = 3000
}

variable "build_command" {
  type        = string
  description = "Build command if needed"
  default     = "echo no build step"
}

variable "start_command" {
  type        = string
  description = "Start command for app"
  default     = "npm start"
}

variable "node_version" {
  type        = string
  description = "Node.js major version"
  default     = "20"
}