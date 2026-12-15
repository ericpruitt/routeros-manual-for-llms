# Firewall and Quality of Service

> This section provides an overview of RouterOS firewall capabilities including NAT, connection tracking, and QoS features for securing traffic, classifying packets, and managing bandwidth.

# Firewall and Quality of Service

This section covers the firewall of RouterOS and its quality of service features. Use it to secure the router and the networks behind it, to translate addresses, and to classify traffic and control its bandwidth.

- [Firewall](firewall-and-quality-of-service/firewall.md): 7 items
- [Packet Flow in RouterOS](firewall-and-quality-of-service/packet-flow-in-routeros.md): The order in which RouterOS facilities process a packet: bridging, routing, MPLS, the firewall chains, NAT, queues, IPsec, VRF, FastPath and FastTrack, with the packet flow diagrams.
- [Connection tracking](firewall-and-quality-of-service/connection-tracking.md): Connection tracking records the connections that pass through or end at the router. It is the basis of the stateful firewall and NAT: view the connection list, use connection states in firewall rules, adjust the timeouts, and FastTrack established connections.
- [Queues](firewall-and-quality-of-service/queues.md): 7 items
- [Kid Control](firewall-and-quality-of-service/kid-control.md): Kid Control limits the internet access of the devices of a child: allowed hours for each day of the week, a rate limit, and pause and resume. RouterOS identifies the devices by their MAC address.
- [NAT-PMP](firewall-and-quality-of-service/nat-pmp.md): NAT-PMP lets LAN clients learn the router's external IPv4 address and request port mappings, so applications accept incoming connections behind NAT without manual port forwarding. Covers enabling the RouterOS NAT-PMP service and assigning external and internal interfaces.
- [UPnP](firewall-and-quality-of-service/upnp.md): Universal Plug and Play (UPnP) in RouterOS: an Internet Gateway Device service that lets LAN applications request port mappings. The router creates dynamic destination NAT rules for the requested ports. Covers enabling the service, marking external and internal interfaces, and the security implications.
- [User Guides](firewall-and-quality-of-service/user-guides.md): 5 items
