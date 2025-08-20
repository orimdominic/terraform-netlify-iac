terraform {
  cloud {
    organization = "orimdominic-org"

    workspaces {
      name    = "ibadan-hashicorp-user-group"
      project = "Static Netlify Website IaaC"
    }
  }

  required_providers {
    aegirhealth-netlify = {
      source  = "AegirHealth/netlify"
      version = "0.6.12"
    }

    netlify = {
      source  = "netlify/netlify"
      version = "0.2.3"
    }

    github = {
      source  = "integrations/github"
      version = "~> 6.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }

  required_version = ">= 1.5"
}
