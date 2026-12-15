# Load Balancing

> Load balancing in RouterOS: use two or more links at the same time, the difference between per-connection and per-packet balancing, which method does which, and a simple failover example.

# Load Balancing

Load balancing spreads traffic over two or more links. A router with two internet links can use both at the same time, and keep working when one of them fails.

There are two kinds of balancing:

- **Per-connection.** All packets of one connection use the same link. This is the only kind that works when you control one end only, for example a home or office router with two internet providers: the other end sees each connection from one public address.
- **Per-packet.** The packets of one connection can use different links. This works reliably, especially for TCP and encrypted connections, only when you control both ends of the links.

| Method |  | Per-connection | Per-packet |
| :-- | :-- | :-- | :-- |
|  Firewall Mangle | Nth | **Yes** | **Yes** |
|  | PCC (Per Connection Classifier) | **Yes** | No |
|  | Other matchers | **Yes** | **Yes** |
| ECMP (Equal Cost Multi-Path) |  | **Yes** | No |
| Bonding | balance-rr | **Yes** | **Yes** |
|  | Other modes | **Yes** | No |
| OSPF |  | **Yes** | No |
| BGP |  | **Yes** | No |

| You want to | See |
| :-- | :-- |
| Use the second internet link only when the first fails | [Failover (WAN Backup)](load-balancing/failover-wan-backup.md) |
| Use two internet links at the same time | [Per connection classifier](load-balancing/per-connection-classifier.md) |
| Join several links between two of your own devices | [Bonding](bonding.md) |
| Check how a recursive route picks its next hop | [Routing decision](../user-guides/routing-and-networking-protocols/routing-decision.md) |
| Balance over equal routes of a routing protocol | [OSPF](../user-guides/routing-and-networking-protocols/unicast/ospf.md) |
| Mark packets and connections for your own balancing rules | [Mangle](../firewall-and-quality-of-service/firewall/mangle.md) |

## Simple failover

The simplest setup with two gateways uses one gateway and changes to the other when the first one fails. Give the second route a larger `distance`, and add `check-gateway` to the routes:

```ros
/ip/route/add gateway=192.168.1.1 distance=1 check-gateway=ping
/ip/route/add gateway=192.168.2.1 distance=2 check-gateway=ping
```

The router pings the gateway of each route. When the first gateway does not answer, its route becomes inactive and the second route takes over. When the first gateway answers again, its route is active again and the second is the backup. [Failover (WAN Backup)](load-balancing/failover-wan-backup.md) has the complete setup and a way to check the path behind the gateway.

## In this section

- [Failover (WAN Backup)](load-balancing/failover-wan-backup.md): WAN failover in RouterOS: use a second internet link when the first one fails, check the link with check-gateway, detect a failure behind the provider's gateway with recursive routes, and see which link is in use.
- [Per connection classifier](load-balancing/per-connection-classifier.md): Per connection classifier (PCC) in RouterOS: balance connections over two internet links with mangle rules, routing tables and failover, a complete example, and how the classifier divides connections.
