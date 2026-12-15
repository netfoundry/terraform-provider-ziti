resource "ziti_host_interfaces_v1_config" "test_host_interfaces_v1_config" {
  name       = "test.host-interfaces.v1"
  interfaces = ["eth0", "eth1"]
}
