# Author: Vinay Lakshmaiah
# Date:   11-Dec-2026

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

data "ziti_host_interfaces_v1_config" "test_v1_host_interfaces_data" {
  name = "test.host-interfaces.v1"
}

output "ziti_host_interfaces_config" {
  value = data.ziti_host_interfaces_v1_config.test_v1_host_interfaces_data
}
