output "site_url" {
  value       = "https://${netlify_site.main.name}.netlify.app"
  description = "The URL of the deployed website"
}
