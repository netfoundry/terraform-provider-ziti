data "ziti_host_interfaces_v1_config" "test_v1_host_interfaces_data" {
  name = "test.host-interfaces.v1"
}

output "ziti_host_interfaces_config" {
  value = data.ziti_host_interfaces_v1_config.test_v1_host_interfaces_data
}
