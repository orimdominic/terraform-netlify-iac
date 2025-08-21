provider "netlify" {
  token             = var.NETLIFY_TOKEN
  default_team_slug = var.NETLIFY_TEAM_SLUG
}

provider "aegirhealth-netlify" {
  token = var.NETLIFY_TOKEN
}

provider "github" {
  token = var.GITHUB_TOKEN
  owner = var.GITHUB_USERNAME
}

provider "random" {

}
