variable "proxy_hosts" {
  type = list(object({
    domain_names   = list(string)
    forward_scheme = string
    forward_host   = string
    forward_port   = number
  }))
}
