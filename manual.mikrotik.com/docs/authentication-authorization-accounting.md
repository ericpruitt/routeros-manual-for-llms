# AAA and User Management

> Authentication, authorization and accounting in RouterOS: router users, certificates, RADIUS, User Manager, PPP users and profiles, Dot1X and the HotSpot captive portal.

# AAA and User Management

This section is about who can use the router and the network behind it, what each user can do, and how the use is counted.

- [User](authentication-authorization-accounting/user.md) has the accounts that manage the router itself.
- [Certificates](authentication-authorization-accounting/certificates.md) has the certificates and keys that the secure services of the router use.
- [RADIUS](authentication-authorization-accounting/radius.md) lets a central server authenticate the users of PPP, DHCP, HotSpot, Dot1X, IPsec, wireless and the router login.
- [User Manager](authentication-authorization-accounting/user-manager.md) is a RADIUS server that runs on RouterOS.
- [PPP AAA](authentication-authorization-accounting/ppp-aaa.md) has the users and profiles of the PPP servers: PPPoE, L2TP, SSTP and others.
- [Dot1X](authentication-authorization-accounting/dot1x.md) authenticates the devices on Ethernet ports with IEEE 802.1X.
- [HotSpot](authentication-authorization-accounting/hotspot-captive-portal.md) shows a login page to the users of a network before they get access.

- [Certificates](authentication-authorization-accounting/certificates.md): Certificates in MikroTik RouterOS: create a certificate authority and sign certificates on the router, use them for services, export and import them, trust other authorities, request certificates, check revocation lists, enrol with SCEP and get public certificates with ACME.
- [Dot1X](authentication-authorization-accounting/dot1x.md): Dot1X is the IEEE 802.1X implementation of RouterOS: authenticate the devices on Ethernet ports with RADIUS, assign VLANs, use guest, reject and server-fail VLANs, authenticate by MAC address, add dynamic switch rules, and connect a RouterOS port as a supplicant.
- [HotSpot - Captive portal](authentication-authorization-accounting/hotspot-captive-portal.md): 1 item
- [PPP AAA](authentication-authorization-accounting/ppp-aaa.md): PPP users and profiles in RouterOS: create profiles and secrets for PPPoE, L2TP, SSTP and other PPP servers, assign addresses, routes and IPv6 prefixes, limit speed and traffic, filter user traffic, run scripts on connect, and hand authentication over to RADIUS.
- [RADIUS](authentication-authorization-accounting/radius.md): RouterOS RADIUS client: add RADIUS servers, authenticate PPP, router login, DHCP and HotSpot users, send accounting, accept Disconnect and CoA requests, use RadSec, and look up the supported RADIUS attributes.
- [User Manager](authentication-authorization-accounting/user-manager.md): User Manager is the RADIUS server of RouterOS: add routers and users, send RADIUS attributes, limit speed, traffic and time with profiles, change the plan of a connected user with CoA, limit simultaneous sessions, use user names with a domain and send other realms to another server, use one-time passwords, create vouchers and reports, and back up the database.
- [User](authentication-authorization-accounting/user.md): RouterOS user management: local user database, user groups and policies, password complexity and expiry, session inactivity handling, SSH key authentication, and RADIUS authentication and accounting for management logins.
