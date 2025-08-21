# Deploy Static Website to Netlify with Terraform

A setup for deploying a static website to Netlify with Terraform.

## Prerequisites

- Git and a GitHub account
- [Terraform CLI ](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/install-cli#install-terraform) version >= 1.5
- [Hashicorp Cloud Platform (HCP) account](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/aws-hcp-terraform#sign-up-for-hcp-terraform)
- [Netlify account](https://app.netlify.com/signup)
- Node.js (v >= 18) and npm (if you will run the website on your local computer)
- Common sense

## How to Set Up

- Clone the repository
- In [terraform.tf](/terraform.tf), replace the values of the attributes in the `terraform.cloud` block to values that correspond to the one in your HCP account.

> Note that only the organisation must have been created beforehand. If the workspace has not been created on your account already, running the `terraform init` command after replacing the values will create it.

```
terraform {
  cloud {
    organization = "YOUR_ORG_NAME"

    workspaces {
      name    = "WORKSPACE_NAME"
      project = "PROJECT_NAME"
    }
  }

  # ...
}
```

- Create a GitHub repository and push the content of this project to it.
- Either create a `terraform.tfvars` file in the root of the project and create the variables using the template in [variables.tf](/variables.tf), or use the template in [variables.tf](/variables.tf) to create HCP environment variables on your account. The variables have their descriptions in their respective blocks.

## How to Run

- If you are interested in running the website locally, in the `app` folder
  - Create a `.env` file in the root of the folder and add the two environment variables: `VITE_CONTENT` (string) and `VITE_TITLE` (string)
  - Install the website's dependencies with your JavaScript package manager (npm, yarn, pnpm, bun)
  - Run the `npm run dev` command to view the website locally through the URL that will be displayed on the terminal
  
- Ensure that you are [logged in](https://developer.hashicorp.com/terraform/tutorials/aws-get-started/aws-hcp-terraform#log-into-hcp-terraform) via the Terraform CLI.
- Run the `terraform init` command in the root folder of the project to initialise the project.
- Run the `terraform validate` command to ensure that all configurations are valid
- Run the `terraform plan` command to preview the changes that will be made on running `terraform apply`.
- If you are comfortable with the output from preceding step, run the `terraform apply` command to deploy

If running `terraform apply` is successful, you should get output similar to the content of the screenshot below.

![Successful Terraform Deployment Screenshot](/assets/successful-terraform-apply-screenshot.png)

`site_url` in the screenshot is the [URL of the deployed website](https://ibadan-hug-nlfy-tf-vezhpa.netlify.app/).

## Notes

- `VITE_CONTENT` and `VITE_TITLE` are for dynamic content on the website. Both environment variables are configured on Netlify through the Terraform deployment (as requested).

- To get your `NETLIFY_TOKEN`, follow the steps at [Netlify Personal Access Token ](https://docs.netlify.com/api-and-cli-guides/api-guides/get-started-with-api/#authentication)

- To get your `GITHUB_TOKEN`, from your GitHub account > Click on your profile picture on the top right >  Settings > Developer settings (bottom left) > Personal access tokens > Tokens (classic) > Generate new token > Generate new token (classic) > Set note for token and select all `public_repo` under `repo` auth scopes > Generate token > Copy token

- To set your credentials on Hashicorp workspace environment variables, within your organisation, click on your workspace name on the dashboard > Variables (on the sidebar) > Add variable
