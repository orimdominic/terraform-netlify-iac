resource "random_string" "site_name_suffix" {
  provider = random

  length  = 6
  lower   = true
  special = false
}

resource "random_string" "content" {
  provider = random

  length  = 100
  special = false
}

resource "random_string" "title" {
  provider = random

  length  = 4
  lower   = true
  special = false
}

provider "netlify" {
  token             = var.NETLIFY_TOKEN
  default_team_slug = var.NETLIFY_TEAM_SLUG
}

data "netlify_team" "team" {
  provider = netlify
}

# Fetch name of site deployed by aegirhealth-netlify "netlify_site" "main"
data "netlify_site" "site" {
  provider = netlify

  name = netlify_site.main.name
}

resource "netlify_environment_variable" "content" {
  provider = netlify

  team_id = data.netlify_team.team.id
  site_id = data.netlify_site.site.id

  key = "VITE_CONTENT"
  values = [
    {
      value   = random_string.content.result,
      context = "all",
    }
  ]
}

resource "netlify_environment_variable" "title" {
  provider = netlify

  team_id = data.netlify_team.team.id
  site_id = data.netlify_site.site.id

  key = "VITE_TITLE"
  values = [
    {
      value   = random_string.title.result,
      context = "all",
    }
  ]
}

resource "netlify_deploy_key" "key" {
  provider = netlify
}

provider "aegirhealth-netlify" {
  token = var.NETLIFY_TOKEN
}


# Define your site
resource "netlify_site" "main" {
  provider = aegirhealth-netlify

  name = "${var.NETLIFY_PROJECT_NAME}-${random_string.site_name_suffix.result}"

  repo {
    repo_branch   = var.GITHUB_REPO_BRANCH
    deploy_key_id = netlify_deploy_key.key.id
    provider      = "github"
    repo_path     = "${var.GITHUB_USERNAME}/${var.GITHUB_REPO}"
    command       = "cd app && npm install && npm run build"
    dir           = "app/dist"
  }
}

provider "github" {
  token = var.GITHUB_TOKEN
  owner = var.GITHUB_USERNAME
}

resource "github_repository_deploy_key" "netlify" {
  provider = github

  title      = "terraform-netlify-deploy-key"
  repository = var.GITHUB_REPO
  key        = netlify_deploy_key.key.public_key
  read_only  = true
}
