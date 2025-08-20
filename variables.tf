variable "NETLIFY_TOKEN" {
  type        = string
  description = "Your Netlify personal access token"
  sensitive   = true
}

variable "NETLIFY_TEAM_SLUG" {
  type        = string
  description = "Your Netlify team slug"
}

variable "NETLIFY_PROJECT_NAME" {
  type        = string
  description = "The name you want the project to appear as on Netlify. A random string suffix will be appended to it to form the website URL"
  default     = "ibadan-hug-nlfy-tf"
}

variable "GITHUB_TOKEN" {
  type        = string
  description = "Your GitHub personal access token"
  sensitive   = true
}

variable "GITHUB_USERNAME" {
  type        = string
  description = "GitHub username for user with the GITHUB_TOKEN"
}

variable "GITHUB_REPO" {
  type        = string
  description = "GitHub repo name for the project as named on GitHub. GitHUb account must be for GITHUB_USERNAME"
}

variable "GITHUB_REPO_BRANCH" {
  type        = string
  description = "GitHub repo branch for deploy in GITHUB_REPO"
}
