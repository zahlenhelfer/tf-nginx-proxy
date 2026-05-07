proxy_hosts = [
  {
    domain_names   = ["npm.test.de"]
    forward_scheme = "http"
    forward_host   = "192.168.178.229"
    forward_port   = 81
  },
  {
    domain_names   = ["test.test.de"]
    forward_scheme = "http"
    forward_host   = "192.168.178.88"
    forward_port   = 81
  }
]
