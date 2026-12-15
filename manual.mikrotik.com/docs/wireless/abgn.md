# 802.11 a/b/g/n

> MikroTik 802.11 a/b/g/n devices use the legacy /interface/wireless menu provided by the wireless package. This section covers the wireless interface, MikroTik-proprietary protocols (Nstreme, Nv2), HWMP+ mesh,...

# 802.11 a/b/g/n

**Package:** `wireless`

This section covers the `wireless` package and its `/interface/wireless` menu. Devices with 802.11a/b/g/n radios use it, and so do 802.11ac devices that run it instead of `wifi-qcom-ac`. `/system/package/print` shows which package a device runs.

The package has the MikroTik protocols for outdoor links, Nstreme and Nv2, as well as WDS, HWMP+ mesh and the original CAPsMAN (`/caps-man`).

| Page | What it covers |
| :-- | :-- |
| [Wireless interface](abgn/wireless-interface.md) | Access point and station modes, security profiles, access and connect lists, virtual access points, scan, WPS, repeater setup |
| [Nv2](abgn/nv2.md) | The TDMA protocol for point-to-point and point-to-multipoint links |
| [HWMP+ mesh](abgn/hwmpplus-mesh.md) | Layer 2 mesh over WDS links |
| [VLANs on wireless](abgn/vlans-on-wireless.md) | Virtual access points in their own VLANs, with bridge VLAN filtering |
| [Interworking profiles](abgn/interworking-profiles.md) | Hotspot 2.0 (802.11u) information for clients |
| [Spectral scan](abgn/spectral-scan.md) | The spectral analyser of supported radios |
| [Wireless troubleshooting](abgn/wireless-troubleshooting.md) | Debug logs, retransmissions and common connection problems |
| [CAPsMAN for the wireless package](abgn/capsman.md) | Central management of `wireless` access points |

:::info
Some 802.11ac devices can run the `/interface/wifi` menu with the `wifi-qcom-ac` package instead. See [Wi-Fi 5 (802.11ac)](wifi-ac.md) to choose. The `wireless` package has no WPA3 and no fast roaming (802.11r); these need the `/interface/wifi` menu.
:::

- [CAPsMAN](abgn/capsman.md): 2 items
- [HWMP+ mesh](abgn/hwmpplus-mesh.md): HWMP+, the MikroTik layer 2 routing protocol for mesh networks of the wireless package: a mesh of access points connected with WDS links, how the reactive and proactive modes work, topology change detection, answers to common questions and setups to avoid.
- [Interworking profiles](abgn/interworking-profiles.md): Interworking profiles of the wireless package: IEEE 802.11u and Hotspot 2.0 information that an access point gives to clients in beacons and ANQP responses, the NAI realm encoding, and a Hotspot 2.0 access point for Orion Wifi with native RadSec or a RadSec proxy.
- [Nv2](abgn/nv2.md): Nv2, the MikroTik TDMA wireless protocol of the wireless package: how the access point schedules the medium, how it compares with 802.11 and Nstreme, the wireless-protocol values, the settings of an Nv2 access point, migration of a network to Nv2, access point synchronization, QoS queues and Nv2 security.
- [Spectral scan](abgn/spectral-scan.md): The spectral scan of the wireless package: the spectral-scan and spectral-history console commands, their options, the interference types they classify, the radios that support them, and the graphical spectral scan in The Dude.
- [VLANs on wireless](abgn/vlans-on-wireless.md): Put two wireless access points of the wireless package into separate VLANs: a router with VLAN interfaces, an access point with a virtual AP, bridge VLAN filtering and vlan-mode=use-tag, two stations, and a check that each station reaches only its own network.
- [wireless-interface](abgn/wireless-interface.md): How the RouterOS wireless package works: access point and station modes, security profiles with WPA2 and EAP, access and connect lists, virtual access points, WDS, scan, WPS, repeater setup, VLAN tagging and the related tools, with a quick access point example and links to the CLI reference for every setting.
- [Wireless troubleshooting](abgn/wireless-troubleshooting.md): Troubleshoot the wireless package: enable the wireless debug log, read the access point and station log messages and their reasons, check retransmissions in the registration table, and answers to common questions about transmit power, CCQ, retries, timeouts, amplifiers, repeaters and Nv2 disconnects.
