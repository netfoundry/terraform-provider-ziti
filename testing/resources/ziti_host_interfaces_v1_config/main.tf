# Author: Vinay Lakshmaiah
# Date:   14-Dec-2026

terraform {
  required_providers {
    ziti = {
      source = "netfoundry/ziti"
    }
  }
}

provider "ziti" {
  //env variables ZITI_API_USERNAME, ZITI_API_PASSWORD and ZITI_API_HOST should be set.
}

resource "ziti_host_interfaces_v1_config" "test_host_interfaces_v1_config" {
  name       = "test.host-interfaces.v1"
  interfaces = ["eth0", "eth1"]
}
