resource "nginxproxymanager_proxy_host" "host" {
  for_each = {
    for idx, host in var.proxy_hosts : "${host.domain_names[0]}" => host
  }

  domain_names   = each.value.domain_names
  forward_scheme = each.value.forward_scheme
  forward_host   = each.value.forward_host
  forward_port   = each.value.forward_port
  access_list_id = 0
  certificate_id = data.nginxproxymanager_certificate.certificate.id

  ssl_forced      = true
  hsts_enabled    = false
  hsts_subdomains = false
  http2_support   = true
}
