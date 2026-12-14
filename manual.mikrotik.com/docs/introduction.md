# Introduction

> MikroTik RouterOS is a powerful network operating system for MikroTik devices, offering routing, firewalling, VPN, wireless management, QoS, automation, and monitoring tools in one platform for network building and...

# Introduction

MikroTik RouterOS is the network operating system that powers MikroTik routers, switches, and wireless devices. It brings together routing, firewalling, VPN, wireless management, quality of service, automation, and monitoring tools in a single platform for building and operating networks of all sizes.

## How the documentation is organized

The sidebar on the left is the map of the manual. Categories are ordered to take you from general knowledge toward specific features, so a reader who works through them top to bottom moves from first contact with a device to advanced configuration.

The flow is:

- **Getting Started** covers how to reach a new device, first-time configuration, installation, licensing, upgrades, and basic security.
- The topic sections that follow each focus on one area of the system: management tools, system information and utilities, diagnostics and monitoring, hardware, wired and wireless connectivity, mobile networking, bridging and switching, network services, routing protocols, firewall and quality of service, virtual private networks, user management, high availability, the Internet of Things, storage, and containers.
- **Developer Guides** cover scripting and the programming interfaces for people who automate RouterOS.
- **CLI Reference** sits at the end as a lookup section rather than a reading section.

Start in Getting Started if a device is new to you. Move to the topic section that matches your task once the base system is in place. Treat the CLI Reference as a dictionary you consult while you work, not a chapter you read front to back.

## Finding information

You have several ways to locate content:

- **Search.** The search box indexes the full text of every page. It is the fastest route when you know a keyword, a command, or a property name.
- **Sidebar and breadcrumbs.** Browse the sidebar to explore a topic, and read the breadcrumb trail at the top of each page to see where you are in the structure.
- **In-page contents.** The list on the right side of a page links to the headings on that page, so you can jump straight to the part you need on longer articles.
- **Version selector.** The version dropdown in the top navigation lets you choose which release of the documentation to read when more than one version is published.

## The CLI Reference

The [CLI Reference](cli-reference.md) documents RouterOS command menus and properties by console path. Look up a feature by its menu, for example `/ip/address` or `/routing/bgp`, to find the available commands, the configuration objects, and every property with its type and default.

This section is generated automatically from the RouterOS system itself rather than written by hand. The menus, commands, and argument types are extracted from the software, so the reference tracks what the system actually exposes. Each parameter lists an argument type, and the legend that explains those types is on the CLI Reference start page. Because the section is generated, look things up by console path and rely on search instead of expecting a hand-edited article for every topic.
