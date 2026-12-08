# Author: Vinay Lakshmaiah
# Date:   08-Dec-2026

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

data "ziti_l2_intercept_v1_config" "test_v1_l2_intercept_data" {
  name = "test.l2.intercept.v1"
}

output "ziti_l2_intercept_config" {
  value = data.ziti_l2_intercept_v1_config.test_v1_l2_intercept_data
}
