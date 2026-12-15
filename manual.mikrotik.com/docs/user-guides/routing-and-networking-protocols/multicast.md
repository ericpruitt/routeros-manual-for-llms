# Multicast Routing Protocols

> Multicast in RouterOS: route multicast with PIM-SM, forward it from one upstream interface with the IGMP proxy, and join groups for tests with the Group Management Protocol.

# Multicast Routing Protocols

RouterOS forwards IP multicast between networks in two ways, and it can act as a multicast receiver for tests:

| Task | Page | Menu |
| :-- | :-- | :-- |
| Route multicast between networks and routers, IPv4 and IPv6 | [PIM-SM](multicast/pim-sm.md) | `/routing/pimsm` |
| Forward IPv4 multicast from one upstream interface (for example IPTV from the WAN) to the LAN | [IGMP Proxy](multicast/igmp-proxy.md) | `/routing/igmp-proxy` |
| Make an interface join multicast groups (IGMP and MLD), to test routing or snooping | [Group Management Protocol](multicast/group-management-protocol.md) | `/routing/gmp` |

Inside one Layer 2 network, multicast needs no routing. To limit it to the bridge ports with receivers, see
[IGMP/MLD snooping](../../bridging-and-switching/user-guides/bridge-igmp-mld-snooping.md).

- [Group Management Protocol](multicast/group-management-protocol.md): Make a RouterOS interface a multicast receiver with /routing/gmp: the router joins IPv4 groups with IGMP and IPv6 groups with MLD, so you can test multicast routing and IGMP or MLD snooping without a separate client.
- [IGMP Proxy](multicast/igmp-proxy.md): Forward multicast from one upstream interface to the LAN with the RouterOS IGMP proxy: configure the upstream and downstream interfaces, accept streams from sources in other subnets, read the multicast forwarding cache, and understand the IGMP versions it uses.
- [PIM-SM](multicast/pim-sm.md): Route IP multicast with PIM-SM in RouterOS: multicast routing between two networks on one router, several routers with a static rendezvous point (RP), RP election with a bootstrap router (BSR), IGMP and MLD queriers, and the checks for neighbors and multicast groups.
