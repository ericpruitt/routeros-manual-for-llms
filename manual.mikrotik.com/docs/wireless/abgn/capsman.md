# CAPsMAN for the wireless package

> CAPsMAN for the wireless package (/caps-man): which CAPsMAN to use, what runs on the CAPsMAN router and on the access points, and the pages of this section: how CAPsMAN works and an office setup with VLANs. The...

# CAPsMAN for the wireless package

**Package:** `wireless`

CAPsMAN (Controlled Access Point system Manager) manages many access points from one router. This section covers the CAPsMAN of the `wireless` package (`/caps-man`), for access points with `/interface/wireless`: 802.11a/b/g/n/ac access points that run the `wireless` package. `/system/package/print` shows the package of a device.

:::info
Access points with the `wifi-qcom` or `wifi-qcom-ac` package (`/interface/wifi`) use a different CAPsMAN: see [WiFi CAPsMAN](../wifi/capsman.md). A `wireless` CAP connects only to the CAPsMAN of the `wireless` package, and a WiFi CAP only to WiFi CAPsMAN. A router without Wi-Fi radios can have both packages and run both CAPsMANs.
:::

## What runs where

| | CAPsMAN router | CAP (access point) |
| :-- | :-- | :-- |
| Service | `/caps-man/manager` with `enabled=yes` | `/interface/wireless/cap` with `enabled=yes` |
| Wi-Fi settings | Configuration, channel, security, datapath and rates profiles; provisioning rules | Only which interfaces CAPsMAN manages and where to find it |
| Wi-Fi interfaces | One interface for each radio and SSID of every CAP, in `/caps-man/interface` | Its own wireless interfaces, set by CAPsMAN |
| Client traffic | With manager forwarding (the default) | With local forwarding |

## In this section

- [How CAPsMAN works (wireless package)](capsman/ap-controller-capsman.md): How CAPsMAN for the wireless package works: how a CAP finds and connects to CAPsMAN (Layer 2 or IP, UDP 5246 and 5247, DTLS), certificates and CAP locking, how provisioning rules give each radio its interfaces, configuration profiles, local and manager forwarding, the access list, RADIUS authentication, CAP upgrades and monitoring.
- [Wi-Fi for an office with CAPsMAN (wireless package)](capsman/capsman-with-vlans.md): Build the Wi-Fi of an office with the CAPsMAN of the wireless package: a staff SSID and a guest SSID on every access point, each in its own VLAN with DHCP, guests kept out of the office LAN by the default firewall, VLAN filtering on the router, access points pinned to the router, local forwarding with VLAN tags on the access points, manager forwarding through the router, and certificates for the CAP connections.

The settings of all `/caps-man` menus are in the CLI reference: [`/caps-man/manager`](../../cli-reference/caps-man/manager.md) and the other `/caps-man` menus.
