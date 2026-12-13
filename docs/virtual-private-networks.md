# Virtual Private Networks

> The VPN and tunnel types of RouterOS and when to use each: WireGuard, IPsec, L2TP, SSTP, OpenVPN, PPPoE, GRE, IPIP, EoIP, 6to4, ZeroTier and PPTP.

# Virtual Private Networks

RouterOS has several ways to connect networks and remote users over another network. Some encrypt the traffic and some only carry it, so choose by what you need:

| You want to | Use |
| :-- | :-- |
| Connect two sites or remote users with strong encryption and little configuration | [WireGuard](virtual-private-networks/wireguard.md) |
| Connect to devices and services of other vendors with a standard, encrypted VPN | [IPsec](virtual-private-networks/ipsec.md) |
| Give remote users access with a user name and a password, with clients that are built into Windows and other systems | [L2TP](virtual-private-networks/l2tp.md) with IPsec, or [SSTP](virtual-private-networks/sstp.md) |
| Give remote users access where only web traffic passes the firewalls | [SSTP](virtual-private-networks/sstp.md), or [OpenVPN](virtual-private-networks/openvpn.md) over TCP |
| Serve or connect OpenVPN clients | [OpenVPN](virtual-private-networks/openvpn.md) |
| Connect subscribers on an Ethernet network, or connect to an internet provider | [PPPoE](virtual-private-networks/pppoe.md) |
| Carry IP packets between two routers without encryption, or with IPsec added | [GRE](virtual-private-networks/gre.md), [IPIP](virtual-private-networks/ipip.md) |
| Carry Ethernet frames between two sites | [EoIP](virtual-private-networks/eoip.md), or L2TP Ether on the [L2TP](virtual-private-networks/l2tp.md) page |
| Carry IPv6 over an IPv4 network | [6to4](virtual-private-networks/6to4.md) |
| Join a ZeroTier network | [ZeroTier](virtual-private-networks/zerotier.md) |
| Host your own ZeroTier network on a router | [Self-hosted ZeroTier controller](virtual-private-networks/zerotier-controller.md) |

[PPTP](virtual-private-networks/pptp.md) is an old protocol with weak encryption. Use it only for devices that have nothing else.

The users of the L2TP, SSTP, OpenVPN, PPPoE and PPTP servers are in one database: see [PPP AAA](authentication-authorization-accounting/ppp-aaa.md).

<DocCardList />
