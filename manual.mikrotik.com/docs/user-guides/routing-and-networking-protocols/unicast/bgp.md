# BGP

> BGP (Border Gateway Protocol) in RouterOS: how the protocol works, how to configure eBGP and iBGP sessions, route reflectors and BGP unnumbered, how the next hop is chosen, route leak prevention with BGP roles, and...

# BGP

RouterOS implements BGP-4 for IPv4 and IPv6, with multiprotocol extensions for the VPN services that run over BGP.
A router runs one or more BGP instances, each with its own AS number and router ID, and a connection for each peer
or group of peers. Routing filters decide which routes are accepted and advertised.

Start with [Understanding BGP](bgp/understanding-bgp.md) for the concepts and [Peering sessions](bgp/peering-sessions.md) for
the configuration.

Related pages: [Route selection and filtering](../route-selection-and-filtering.md) (routing filters for BGP),
[RPKI](rpki.md) (origin and ASPA validation), [EVPN](evpn.md), [VRF](../vrf.md) (L3VPN) and
[VPLS](../mpls/vpls.md).

<DocCardList />
