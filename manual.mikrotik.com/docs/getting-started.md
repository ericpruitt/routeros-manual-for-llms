# Getting Started

> Getting Started: connect to a new MikroTik router, set up internet access, the local network and Wi-Fi, secure the router, install and upgrade RouterOS, manage the configuration and licences, and learn the networking...

# Getting Started

These pages bring a new router into service and keep the base system maintained. If you have a new MikroTik router, start with [First Time Configuration](getting-started/first-time-configuration.md): it shows how to connect to the router and log in, then how to set up internet access.

| Task | Page | Menu |
| :-- | :-- | :-- |
| Connect to a new router, set up internet access, NAT and Wi-Fi | [First Time Configuration](getting-started/first-time-configuration.md) | `/ip/dhcp-client`, `/ip/firewall/nat` |
| Set up the local network on a router with no default configuration | [Manual Network Setup](getting-started/manual-network-setup.md) | `/interface/bridge`, `/ip/dhcp-server` |
| Protect the router against unwanted access | [Securing your router](getting-started/securing-your-router.md) | `/user`, `/ip/service` |
| Learn the basics: layers, Ethernet, IPv4, ARP, TCP and IPv6 | [Networking Fundamentals](getting-started/networking-fundamentals.md) | `/ip/address`, `/ip/arp`, `/ipv6/address` |
| Install RouterOS, add packages and upgrade | [Installation and Upgrade](getting-started/installation-and-upgrade.md) | `/system/package` |
| Back up, export, import and reset the configuration | [Configuration Management](getting-started/configuration-management.md) | `/system/backup`, `/export` |
| Find out how RouterOS is licensed on MikroTik hardware, CHR and x86 | [RouterOS Licensing](getting-started/routeros-licensing.md) | `/system/license` |
| Check which features each architecture supports | [Software Specifications](getting-started/software-specifications.md) | |
| Upgrade a router from RouterOS v6 to v7 | [Upgrading to v7](getting-started/upgrading-to-v7.md) | `/system/package/update` |
| Create a diagnostic file for MikroTik support | [Supout.rif](getting-started/supout-rif.md) | `/system/sup-output` |

- [First Time Configuration](getting-started/first-time-configuration.md): Set up a new MikroTik router for a home or office: connect and log in, set a password, keep or replace the default configuration, connect to the internet with DHCP, a static address or PPPoE, check the connection, set up NAT and port forwarding, and Wi-Fi, with WinBox and CLI steps.
- [Manual Network Setup](getting-started/manual-network-setup.md): Set up the local network of a MikroTik router that has no default configuration: start from a clean configuration, create a bridge, add the LAN IP address and run the DHCP server setup, in the CLI or in WinBox and WebFig.
- [Securing your router](getting-started/securing-your-router.md): This page provides security recommendations for MikroTik RouterOS, including upgrading RouterOS versions, changing default usernames and passwords, securing access with firewall rules and VPNs, disabling unnecessary services like MAC-Telnet and Neighbor Discovery, and managing DNS caching to enhance router security.
- [Networking Fundamentals](getting-started/networking-fundamentals.md): 2 items
- [Installation and Upgrade](getting-started/installation-and-upgrade.md): 5 items
- [Configuration Management](getting-started/configuration-management.md): 5 items
- [RouterOS Licensing](getting-started/routeros-licensing.md): 3 items
- [Software Specifications](getting-started/software-specifications.md): 1 item
- [Upgrading to v7](getting-started/upgrading-to-v7.md): Upgrade a router from RouterOS v6 to v7: what to prepare, how to run the upgrade, what the one-time configuration conversion does with BGP, OSPF, MPLS, routing filters, PIM-SM and User Manager, and what to check afterwards.
- [Supout.rif](getting-started/supout-rif.md): A supout.rif file is a diagnostic snapshot of the router for MikroTik support. Create it from the CLI, WinBox or WebFig, download it and open it with the Supout.rif viewer.
