# v2.2.3

## What's New

* Added `allowed_source_addresses` as an optional attribute of `ziti_intercept_v1_config` (resource and data source), matching the upstream `intercept.v1` `allowedSourceAddresses` schema field.
    * White list of source IPs/CIDRs that can be intercepted. Hosting tunnelers establish local routes for the specified source addresses so binding will succeed. All IPs can be intercepted if this is not set.

* Added `ziti_l2_intercept_v1_config` resource and data source for the controller's built-in `l2.intercept.v1` config type.
    * `l2.intercept.v1` intercepts Ethernet frames for a Layer 2 service, forwarding only frames whose EtherType is in the required `eth_types` list (e.g. `0x0800` for IPv4, `0x0806` for ARP, `0x86DD` for IPv6); frames with any other EtherType are dropped. An optional `dial_options` block (`identity`, `connect_timeout_seconds`) controls how the hosting tunneler dials a terminator, mirroring `ziti_intercept_v1_config`'s `dial_options`.

* Added `ziti_l2_host_v1_config` resource and data source for the controller's built-in `l2.host.v1` config type.
    * `l2.host.v1` describes the Layer 2 destination for a Layer 2 service, bridging the configured `bridge_ifs` network interfaces with the tunneler's tap interface. An optional `listen_options` block (`identity`, `listen_identity_type`, `bind_using_edge_identity`, `cost`, `precedence`, `connect_timeout`/`connect_timeout_seconds`, `max_connections`) mirrors the `listen_options` already supported by `ziti_host_v1_config`/`ziti_host_v2_config`.

* Added `ziti_host_interfaces_v1_config` resource and data source for the controller's built-in `host-interfaces.v1` config type.
    * `host-interfaces.v1` names the network interfaces a tunneler should bind to when hosting a service, the hosting-side counterpart to `ziti_interfaces_v1_config`'s `interfaces.v1`.

* Fixed `ziti_service`'s `terminator_strategy` validator, which allowed the non-existent `"ha"` value and rejected the real, built-in `"sticky"` strategy.
    * The OpenZiti controller only registers four terminator strategies: `smartrouting`, `random`, `weighted`, and `sticky`. `"sticky"` is now accepted, and `"ha"` is no longer accepted.

# v2.2.2

## What's New

* Added `listen_identity_type` as an optional attribute of `listen_options` in `ziti_host_v1_config` and `ziti_host_v2_config` (resources and data sources), matching the upstream `host.v1`/`host.v2` `listenOptions.listenIdentityType` schema field.
    * Only `"dns"` is currently a valid value. Requires an OpenZiti controller version **2.0.9 or above**; older controllers will reject it with a `COULD_NOT_VALIDATE` error, so leave it unset unless your controller is on a supported version.


# v2.2.1

## What's New

* Added `enroll_to_token_enabled`, `enroll_to_cert_enabled`, `enroll_name_claims_selector`, `enroll_attribute_claims_selector`, and `enroll_auth_policy_id` as optional attributes of `ziti_external_jwt_signer` (resource and data source), so JIT enrollment settings can be managed through the provider instead of being reset on every unrelated `apply`.
    * [Issue #58](https://github.com/netfoundry/terraform-provider-ziti/issues/58)

        * All five attributes are optional and computed: if a signer already has these set outside of Terraform (e.g. via the `ziti` CLI), a `terraform refresh`/`plan`/`apply` after upgrading picks up and preserves the existing values automatically, with no config changes required. Updates are still sent as a full PUT, but these attributes always carry their current value through the plan, so a full-replace update never resets them.

* Changed `scopes` on `ziti_external_jwt_signer` (resource and data source) from an ordered list to a set, removing a perpetual plan diff caused by the controller storing scopes in a different order than configured.


# v2.2.0

## What's New

* Added terraform provider code for Proxy v1 config
* Added terraform provider code for Interfaces v1 config
* Removed setting of connectTimeoutSeconds default value in dial_options schema
* Added missing validation on "Allowed Addresses" - Rejects protocol expression patterns like http:// https:// amqp:// jdbc://