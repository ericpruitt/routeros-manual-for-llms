# Introduction to SwitchOS (SwOS)

> SwitchOS (SwOS) is a lightweight operating system built exclusively for the administration of MikroTik switching hardware. It delivers maximum wire-speed Layer 2 forwarding capability across all standard Ethernet...

# Introduction to SwitchOS (SwOS)

SwitchOS (SwOS) is a lightweight operating system built exclusively for the administration of MikroTik switching hardware. It delivers maximum wire-speed Layer 2 forwarding capability across all standard Ethernet frames, handling IPv4, IPv6, and non-IP traffic seamlessly.

## Core & Advanced Features

Beyond standard managed switch capabilities, SwOS offers a robust suite of networking features:

* **VLAN Management:** Full configuration support for complex VLAN setups, including access and trunking ports.
* **Traffic Control:** Advanced broadcast storm control, bandwidth limiting, and port-to-port forwarding settings.
* **Monitoring & Mirroring:** Ingress/egress traffic mirroring along with real-time port-level statistics.
* **Security & Filtering:** A granular Access Control List (ACL) engine capable of matching traffic by MAC, IP, and port-level rules.
* **Hardware Offloading:** Direct hardware-driven manipulation of specific MAC and IP header fields on supported device models.

:::note Management Limitation

SwOS is configured exclusively through a standard web browser (HTTP) over IPv4. It does not support command-line interface (CLI) access via serial console/SSH, API access, WinBox, or other alternative management protocols.

:::

- [CRS3xx and CSS3xx Series Manual](swos/crs3.md): Summary
- [CSS106 (RB260) series Manual](swos/css106.md): SwOS configuration manual for the MikroTik CSS106 (RB260) series switch: port and link settings, VLANs, SFP, statistics, and system management.
- [CSS610 series Manual](swos/css610.md): Summary
- [GPEN21 series Manual](swos/gpen21.md): SwOS Lite manual for the MikroTik GPEN21 smart PoE power injector and repeater: features, port settings, VLANs, and switch management.
- [Cannot upgrade SwOS](swos/troubleshooting.md): ---
