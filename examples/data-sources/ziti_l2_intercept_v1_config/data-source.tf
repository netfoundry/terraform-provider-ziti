data "ziti_l2_intercept_v1_config" "test_v1_l2_intercept_data" {
  name = "test.l2.intercept.v1"
}

output "ziti_l2_intercept_config" {
  value = data.ziti_l2_intercept_v1_config.test_v1_l2_intercept_data
}
