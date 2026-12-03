resource "ziti_host_v2_config" "simple_host_v2" {
  name = "simple_host.host.v2"
  terminators = [
    {
      address                  = "localhost"
      port                     = 5432
      protocol                 = "tcp"
      allowed_source_addresses = ["192.168.1.1"]
  }]
}

resource "ziti_host_v2_config" "test_host_v2" {
  name = "test.host.v2"
  terminators = [
    {
      address                  = "localhost"
      port                     = 5432
      protocol                 = "tcp"
      allowed_source_addresses = ["192.168.1.1"]
      forward_protocol         = true
      allowed_protocols        = ["tcp", "udp"]
    },
    {
      address                  = "localhost"
      port                     = 5432
      protocol                 = "tcp"
      forward_protocol         = true
      forward_address          = true
      forward_port             = true
      allowed_addresses        = ["localhost"]
      allowed_source_addresses = ["192.168.1.1"]
      allowed_protocols        = ["tcp", "udp"]
      forward_address_translations = [
        {
          from          = "192.168.1.0"
          to            = "172.16.4.0"
          prefix_length = 24
        },
        {
          from          = "10.0.0.0"
          to            = "10.10.0.0"
          prefix_length = 16
        }
      ]
      http_checks = [
        {
          url            = "https://localhost/health"
          method         = "GET"
          expect_status  = 200
          expect_in_body = "healthy"
          interval       = "5s"
          timeout        = "10s"
          actions = [
            {
              trigger  = "fail"
              duration = "10s"
              action   = "mark unhealthy"
            }
          ]
        }
      ]
      port_checks = [
        {
          address  = "localhost"
          interval = "5s"
          timeout  = "10s"
          actions = [
            {
              trigger  = "fail"
              duration = "10s"
              action   = "mark unhealthy"
            }
          ]
        }
      ]
      listen_options = {
        connect_timeout = "10s"
        precedence      = "default"
        identity        = "my-tunneler-identity"
        # listen_identity_type requires an OpenZiti controller version 2.0.9 or above
        listen_identity_type = "dns"
      }
      allowed_port_ranges = [
        {
          low  = 80
          high = 443
        }
      ]
    },
    {
      address                  = "localhost"
      port                     = 5432
      protocol                 = "tcp"
      forward_protocol         = true
      forward_address          = true
      forward_port             = true
      allowed_addresses        = ["localhost"]
      allowed_source_addresses = ["192.168.1.2"]
      allowed_protocols        = ["tcp", "udp"]
      http_checks = [
        {
          url            = "https://localhost/health1"
          method         = "GET"
          expect_status  = 200
          expect_in_body = "healthy"
          interval       = "5s"
          timeout        = "10s"
          actions = [
            {
              trigger  = "fail"
              duration = "10s"
              action   = "mark unhealthy"
            }
          ]
        }
      ]
      port_checks = [
        {
          address  = "localhost"
          interval = "10s"
          timeout  = "15s"
          actions = [
            {
              trigger  = "fail"
              duration = "10s"
              action   = "mark unhealthy"
            }
          ]
        }
      ]
      listen_options = {
        connect_timeout = "10s"
        precedence      = "default"
      }
      allowed_port_ranges = [
        {
          low  = 80
          high = 445
        }
      ]
      proxy = {
        address = "test.com"
      }
  }]
}