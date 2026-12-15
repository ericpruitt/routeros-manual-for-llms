# High Availability Solutions

> High availability in RouterOS: bonding, multi-chassis link aggregation (MLAG), VRRP, WAN failover and load balancing over several internet links, and which one to use for what.

# High Availability Solutions

This section is about keeping the network working when a link or a device fails, and about using several links at the same time.

| You want to | See |
| :-- | :-- |
| Join several links between two devices into one | [Bonding](high-availability-solutions/bonding.md) |
| Connect a device to two switches with one LACP bond | [Multi-chassis Link Aggregation Group](high-availability-solutions/multi-chassis-link-aggregation-group.md) |
| Keep the gateway address of a network alive when a router fails | [VRRP](high-availability-solutions/vrrp.md) |
| Use a second internet link when the first one fails | [Failover (WAN Backup)](high-availability-solutions/load-balancing/failover-wan-backup.md) |
| Use two internet links at the same time | [Per connection classifier](high-availability-solutions/load-balancing/per-connection-classifier.md) |

- [Bonding](high-availability-solutions/bonding.md): Bonding in RouterOS: join several Ethernet-like interfaces into one link for more capacity and failover, monitor the links with MII or ARP, choose a mode (LACP, balance-xor, balance-rr, active-backup and others) and check the state.
- [Load Balancing](high-availability-solutions/load-balancing.md): 2 items
- [Multi-chassis Link Aggregation Group](high-availability-solutions/multi-chassis-link-aggregation-group.md): MLAG in RouterOS enables physical redundancy by configuring LACP bonds across two devices, allowing the client to perceive a single connection while ensuring failover. It uses ICCP for peer communication, supports STP protocols, and requires careful VLAN configuration on dedicated ports. MLAG is CPU-intensive for large networks and is not compatible with L3 hardware offloading
- [User Guides](high-availability-solutions/user-guides/bonding-examples.md): 2 items
- [VRRP](high-availability-solutions/vrrp.md): VRRP provides a redundant default gateway by combining RouterOS routers into a virtual router. The page covers the protocol, virtual MAC addresses, master election and preemption, IPv4 and IPv6 configuration, connection tracking synchronization, group authority, and troubleshooting.
