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

- [Routing Decision](routing-and-networking-protocols/routing-decision.md): Routing decision in MikroTik RouterOS involves selecting paths for packet transmission using FIB and RIB tables, managing connected networks, default routes, and hardware offloading for efficient packet forwarding.
- [Moving from ROSv6 to ROSv7](routing-and-networking-protocols/moving-from-rosv6-to-rosv7.md): What works differently in RouterOS v7 routing compared with v6: routing tables and rules, policy routing with mangle, nexthop lookup, OSPF, BGP (instance, connection, template, networks, advertisements), routing filters, RPKI and RIP, with v7 examples.
- [Routing Protocol Multi-core Support](routing-and-networking-protocols/routing-protocol-multi-core-support.md): RouterOS runs routing tasks such as FIB updates, routing protocols and BGP sessions in separate processes. How to see the processes and their memory, and how BGP input and output affinity places sessions in processes.
- [Policy Routing](routing-and-networking-protocols/policy-routing.md): Policy routing in RouterOS allows steering traffic based on criteria to specific gateways, using custom routing tables and rules. It supports dynamic routing decisions with firewall mangle marking or basic routing rule configurations for traffic control.
- [VRF](routing-and-networking-protocols/vrf.md): Configure VRFs in RouterOS: create a VRF and its routing table, routes and gateways in a VRF, VRF-aware services, firewall rules for VRF interfaces, VRF-lite internet access with NAT, route leaking with static routes and BGP VPN, and an MPLS VPN (L3VPN) between two PE routers.
- [Unicast](routing-and-networking-protocols/unicast.md): 7 items
- [MPLS](routing-and-networking-protocols/mpls.md): 4 items
- [Multicast](routing-and-networking-protocols/multicast.md): 3 items
- [Route Distinguisher and Route Target](routing-and-networking-protocols/route-distinguisher-and-route-target.md): Route distinguishers make equal customer prefixes unique VPN routes, and route targets decide which VRF or VPN instance imports a route. Formats, encoding and an L3VPN example.
- [Route Selection and Filtering](routing-and-networking-protocols/route-selection-and-filtering.md): Routing filters in RouterOS accept, reject and change the routes that routing protocols receive and send, with script-like rules grouped in chains. Select rules choose which candidate routes BGP sends to a peer.
