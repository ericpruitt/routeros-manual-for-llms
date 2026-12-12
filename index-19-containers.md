# Containers

- [Container](https://manual.mikrotik.com/docs/containers.md): This page documents MikroTik RouterOS container support, covering configuration, virtual interfaces, storage, and security considerations. It details properties like restart intervals, DNS settings, CPU allocation,...

## Apps

- [Apps](https://manual.mikrotik.com/docs/containers/apps.md): Install, manage, and create container applications with the RouterOS Apps menu, including the setup wizard and custom compose YAML files.
- [List of available Apps](https://manual.mikrotik.com/docs/containers/apps/available-apps.md): Reference list of the container apps in the RouterOS app catalog, with a short description of each and the CPU architectures it supports.
- [VETH](https://manual.mikrotik.com/docs/containers/veth.md): A veth connects a container to RouterOS: one end is a router interface, the other the container's network interface. Put a container behind NAT or on the LAN with DHCP, IPv4 and IPv6.

## User Guides

- [Pair Claire with Home Assistant on hAP be³ Media](https://manual.mikrotik.com/docs/containers/user-guides/claire-homeassistant.md): Install the Thread-enabled Home Assistant app on hAP be³ Media and pair a Claire air quality sensor with the Home Assistant Companion app.
- [Container - FreeRADIUS server](https://manual.mikrotik.com/docs/containers/user-guides/container-freeradius-server.md): Run a FreeRADIUS server in a RouterOS container, add a RADIUS client and a user, and log in to the router with that user.
- [Container - HAProxy](https://manual.mikrotik.com/docs/containers/user-guides/container-haproxy.md): Run HAProxy in a RouterOS container as a reverse proxy for other containers, and serve HTTPS with Let's Encrypt certificates that Certbot renews and installs in HAProxy without a restart.
- [Container - HomeAssistant](https://manual.mikrotik.com/docs/containers/user-guides/container-homeassistant.md): Run Home Assistant in a RouterOS container: network, configuration mount, time zone, image download, first start and resource use.
- [Container - Matrix (Synapse)](https://manual.mikrotik.com/docs/containers/user-guides/container-matrix-synapse.md): Run a Synapse Matrix server with a PostgreSQL database in RouterOS containers, register a user, and add a Discord bridge.
- [Container - mosquitto MQTT server](https://manual.mikrotik.com/docs/containers/user-guides/container-mosquitto-mqtt-server.md): This page introduces using MikroTik RouterOS containers to run an eclipse-mosquitto MQTT server for IoT applications, detailing container setup steps including networking, environment variables, and mounts with SSL...
- [Container - Postgres](https://manual.mikrotik.com/docs/containers/user-guides/container-postgres.md): This guide provides step-by-step instructions for setting up PostgreSQL and pgAdmin containers on MikroTik RouterOS, including creating mount points, configuring environment variables, and starting the containers...
- [Container - Kubernetes (RKE2) single-node cluster](https://manual.mikrotik.com/docs/containers/user-guides/container-rke2-kubernetes.md): This guide shows how to install a single-node Kubernetes cluster on a ROSE Data Server (RDS) with the RKE2 container for RouterOS: storage, network, configuration files, the container itself, and access with kubectl...
- [Container - ThingsBoard MQTT/HTTP server](https://manual.mikrotik.com/docs/containers/user-guides/container-thingsboard-mqtt-http-server.md): Run the ThingsBoard IoT platform in a RouterOS container, send data to it from RouterOS with MQTT, and enable HTTPS and MQTT over TLS with a certificate made on the router.

