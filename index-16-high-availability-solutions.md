# High Availability Solutions

- [High Availability Solutions](https://manual.mikrotik.com/docs/high-availability-solutions.md): High availability in RouterOS: bonding, multi-chassis link aggregation (MLAG), VRRP, WAN failover and load balancing over several internet links, and which one to use for what.
- [Bonding](https://manual.mikrotik.com/docs/high-availability-solutions/bonding.md): Bonding in RouterOS: join several Ethernet-like interfaces into one link for more capacity and failover, monitor the links with MII or ARP, choose a mode (LACP, balance-xor, balance-rr, active-backup and others) and...

## Load Balancing

- [Load Balancing](https://manual.mikrotik.com/docs/high-availability-solutions/load-balancing.md): Load balancing in RouterOS: use two or more links at the same time, the difference between per-connection and per-packet balancing, which method does which, and a simple failover example.
- [Failover (WAN Backup)](https://manual.mikrotik.com/docs/high-availability-solutions/load-balancing/failover-wan-backup.md): WAN failover in RouterOS: use a second internet link when the first one fails, check the link with check-gateway, detect a failure behind the provider's gateway with recursive routes, and see which link is in use.
- [Per connection classifier](https://manual.mikrotik.com/docs/high-availability-solutions/load-balancing/per-connection-classifier.md): Per connection classifier (PCC) in RouterOS: balance connections over two internet links with mangle rules, routing tables and failover, a complete example, and how the classifier divides connections.
- [Multi-chassis Link Aggregation Group](https://manual.mikrotik.com/docs/high-availability-solutions/multi-chassis-link-aggregation-group.md): MLAG in RouterOS enables physical redundancy by configuring LACP bonds across two devices, allowing the client to perceive a single connection while ensuring failover. It uses ICCP for peer communication, supports...

## User Guides

- [Bonding Examples](https://manual.mikrotik.com/docs/high-availability-solutions/user-guides/bonding-examples.md): Bonding example for RouterOS: join two EoIP tunnels over two separate links between two routers into one bonded link, test it, and add ARP link monitoring so that a failed link is not used.
- [VRRP Configuration Examples](https://manual.mikrotik.com/docs/high-availability-solutions/user-guides/vrrp-configuration-examples.md): Basic VRRP configuration examples for RouterOS: a master and backup pair with a shared gateway, load sharing with two virtual routers, and a pair without preemption.
- [VRRP](https://manual.mikrotik.com/docs/high-availability-solutions/vrrp.md): VRRP provides a redundant default gateway by combining RouterOS routers into a virtual router. The page covers the protocol, virtual MAC addresses, master election and preemption, IPv4 and IPv6 configuration,...

