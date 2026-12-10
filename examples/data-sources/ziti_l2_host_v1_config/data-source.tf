data "ziti_l2_host_v1_config" "test_v1_l2_host_data" {
  name = "test.l2.host.v1"
}

output "ziti_l2_host_config" {
  value = data.ziti_l2_host_v1_config.test_v1_l2_host_data
}
