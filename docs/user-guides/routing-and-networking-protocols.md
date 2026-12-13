# Routing and Networking Protocols

> Routing in RouterOS: how the router chooses routes, routing filters, policy routing, VRF and L3VPN, unicast, MPLS and multicast protocols, multi-core routing and the changes from RouterOS v6 to v7.

# Routing and Networking Protocols

These pages explain how RouterOS chooses and installs routes, and how to configure the routing protocols.

| Task | Page | Menu |
| :-- | :-- | :-- |
| Understand how the router chooses a route and resolves its gateway | [Routing Decision](routing-and-networking-protocols/routing-decision.md) | `/ip/route`, `/routing/route` |
| Accept, reject or change the routes that protocols receive and send | [Route Selection and Filtering](routing-and-networking-protocols/route-selection-and-filtering.md) | `/routing/filter/rule` |
| Send traffic through another gateway by source, interface or mark | [Policy Routing](routing-and-networking-protocols/policy-routing.md) | `/routing/table`, `/routing/rule` |
| Keep the routes of customers or services apart, and build an L3VPN | [VRF](routing-and-networking-protocols/vrf.md) | `/ip/vrf`, `/routing/bgp/vpn` |
| Choose route distinguishers and route targets for VPN services | [Route Distinguisher and Route Target](routing-and-networking-protocols/route-distinguisher-and-route-target.md) | `/routing/bgp/vpn` |
| Run BGP, OSPF, RIP, IS-IS, BFD, RPKI or EVPN | [Unicast](routing-and-networking-protocols/unicast.md) | `/routing` |
| Switch packets by labels with LDP or RSVP-TE, and build VPLS | [MPLS](routing-and-networking-protocols/mpls.md) | `/mpls` |
| Route multicast with PIM-SM or the IGMP proxy | [Multicast](routing-and-networking-protocols/multicast.md) | `/routing/pimsm`, `/routing/igmp-proxy` |
| See the routing processes and spread BGP sessions over the CPU cores | [Routing Protocol Multi-core Support](routing-and-networking-protocols/routing-protocol-multi-core-support.md) | `/routing/stats/process` |
| Move a routing configuration from RouterOS v6 | [Moving from ROSv6 to ROSv7](routing-and-networking-protocols/moving-from-rosv6-to-rosv7.md) | |

<DocCardList />
