resource "ziti_l2_intercept_v1_config" "test_l2_intercept_v1_config" {
  name      = "test.l2.intercept.v1"
  eth_types = ["0x0800", "0x0806", "0x86DD"]
  dial_options = {
    "connect_timeout_seconds" = "10"
    "identity"                = "test"
  }
}
