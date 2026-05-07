output "certificate" {
  value = data.nginxproxymanager_certificate.certificate.domain_names
}

output "new_proxy_host" {
  value = nginxproxymanager_proxy_host.host
}
