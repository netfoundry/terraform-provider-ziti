resource "ziti_intercept_v1_config" "test_intercept_v1_config" {
  name                     = "test.intercept.v1"
  addresses                = ["test.com"]
  allowed_source_addresses = ["192.168.1.0/24", "10.0.0.1"]
  dial_options = {
    "connect_timeout_seconds" = "10"
    "identity"                = "test"
  }
  port_ranges = [
    {
      low  = 80
      high = 443
    }
  ]
  protocols = ["tcp", "udp"]
  source_ip = "10.10.10.10"
}