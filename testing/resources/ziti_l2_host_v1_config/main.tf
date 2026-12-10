# Author: Vinay Lakshmaiah
# Date:   10-Dec-2026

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

resource "ziti_l2_host_v1_config" "test_l2_host_v1_config" {
  name       = "test.l2.host.v1"
  bridge_ifs = ["eth1", "eth2"]
  listen_options = {
    bind_using_edge_identity = false
    connect_timeout          = "10s"
    cost                     = 0
    identity                 = "my-tunneler-identity"
    # listen_identity_type requires an OpenZiti controller version 2.0.9 or above
    listen_identity_type = "dns"
    max_connections      = 3
    precedence           = "default"
  }
}
