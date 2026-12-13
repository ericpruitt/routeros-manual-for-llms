# List of menus with sensitive parameters

> RouterOS menus with sensitive parameters (passwords, keys and secrets), how print and export hide them, and how to show them with show-sensitive.

# List of menus with sensitive parameters

Sensitive parameters are passwords, pre-shared keys, private keys and other secrets. RouterOS leaves
them out of `print` and `export` output: the export line has no such parameter, and `print` has no
column or field for it. To see the values, add `show-sensitive`:

- `/ppp/secret/print show-sensitive` shows the passwords of PPP secrets.
- `/export show-sensitive` writes the whole configuration with the sensitive values.
- `/export hide-sensitive` gives the same output as a plain `/export`.

For more about export, see [Export the configuration](../configuration-management.md#export-the-configuration).

User accounts in `/user` are not exported at all (user groups are), so their passwords are never in an
export, not even with `show-sensitive`. WinBox hides sensitive values when the "Hide password" option is
enabled.

## Show a hidden value

The password of a PPP secret is a sensitive parameter. Create a secret, then print it without and with
`show-sensitive`:

```routeros
/ppp/secret/add name=mario password=Ch4ngeMe-2u
/ppp/secret/print
/ppp/secret/print show-sensitive
```

```text
[admin@MikroTik] > /ppp/secret/print
Columns: NAME, SERVICE, PROFILE
# NAME   SERVICE  PROFILE
0 mario  any      default

[admin@MikroTik] > /ppp/secret/print show-sensitive
Columns: NAME, SERVICE, PASSWORD, PROFILE
# NAME   SERVICE  PASSWORD     PROFILE
0 mario  any      Ch4ngeMe-2u  default
```

When you need an export to restore the router later, add `show-sensitive` and keep the file as safe
as the router itself: it holds the secrets in plain text.

## Menus

The table lists the menus where sensitive parameters can be configured, the parameter names, and the page
that describes the menu.

| Menu | Parameter names | Documentation |
| :-- | :-- | :-- |
| `/caps-man/access-list` | private-passphrase | [`/caps-man/access-list`](../../cli-reference/caps-man/access-list.md) |
| `/caps-man/security` | passphrase | [`/caps-man/security`](../../cli-reference/caps-man/security.md) |
| `/certificate` | export-passphrase, passphrase, challenge-password, pin, key-passphrase, challenge-passphrase | [Export certificates](../../authentication-authorization-accounting/certificates.md#export-certificates), [Import a certificate with its private key](../../authentication-authorization-accounting/certificates.md#import-a-certificate-with-its-private-key). The `pin` parameter belongs to the `card-reinstall` and `card-verify` commands. |
| `/container/config` | password | [Containers](../../containers.md) |
| `/disk` | smb-password, smb-server-password, sshfs-password, nvme-tcp-password, nvme-tcp-server-password, self-encryption-password, encryption-key | [SMB](../../storage/smb.md), [NVMe over TCP](../../storage/nvme-over-tcp.md), [Self-encrypting drives](../../storage/self-encrypting-drives.md) |
| `/interface/6to4` | ipsec-secret | [6to4](../../virtual-private-networks/6to4.md) |
| `/interface/dot1x/client` | password | [Dot1X](../../authentication-authorization-accounting/dot1x.md) |
| `/interface/eoip`, `/interface/eoipv6` | ipsec-secret | [EoIP](../../virtual-private-networks/eoip.md) |
| `/interface/gre`, `/interface/gre6` | ipsec-secret | [GRE](../../virtual-private-networks/gre.md) |
| `/interface/ipip`, `/interface/ipipv6` | ipsec-secret | [Protect the tunnel with IPsec](../../virtual-private-networks/ipip.md#protect-the-tunnel-with-ipsec) |
| `/interface/l2tp-client` | password, ipsec-secret | [L2TP](../../virtual-private-networks/l2tp.md) |
| `/interface/l2tp-ether` | ipsec-secret | [L2TP](../../virtual-private-networks/l2tp.md) |
| `/interface/l2tp-server/server` | ipsec-secret | [L2TP](../../virtual-private-networks/l2tp.md) |
| `/interface/lte` | pin | [LTE/5G](../../mobile-networking/lte-5g.md) |
| `/interface/lte/apn` | password | [LTE/5G](../../mobile-networking/lte-5g.md) |
| `/interface/macsec` | cak | [Manage keys and ciphers](../../bridging-and-switching/macsec.md#manage-keys-and-ciphers) |
| `/interface/ovpn-client` | password | [OpenVPN](../../virtual-private-networks/openvpn.md) |
| `/interface/ppp-client` | password, pin | [PPP](../../mobile-networking/ppp.md) |
| `/interface/pppoe-client` | password | [PPPoE](../../virtual-private-networks/pppoe.md) |
| `/interface/pptp-client` | password | [PPTP](../../virtual-private-networks/pptp.md) |
| `/interface/sstp-client` | password | [SSTP](../../virtual-private-networks/sstp.md) |
| `/interface/vrrp` | password | [`/interface/vrrp`](../../cli-reference/interface/vrrp.md) |
| `/interface/w60g` | password | [W60G](../../wireless/w60g.md) |
| `/interface/wifi` | passphrase, eap-password | [WiFi](../../wireless/wifi.md) |
| `/interface/wireguard` | private-key | [WireGuard](../../virtual-private-networks/wireguard.md) |
| `/interface/wireguard/peers` | private-key, preshared-key. The `show-client-config` command also shows the private key. | [WireGuard](../../virtual-private-networks/wireguard.md) |
| `/interface/wireless` | nv2-preshared-key | [Wireless interface](../../wireless.md) |
| `/interface/wireless/access-list` | private-key, private-pre-shared-key, management-protection-key | [Wireless interface](../../wireless.md) |
| `/interface/wireless/security-profiles` | wpa-pre-shared-key, wpa2-pre-shared-key, static-key-0, static-key-1, static-key-2, static-key-3, static-sta-private-key, management-protection-key, mschapv2-password | [Wireless interface](../../wireless.md) |
| `/iot/lora/servers` | key | [LoRa servers](../../internet-of-things/lora/general-properties.md#servers) |
| `/iot/mqtt/brokers` | password | [MQTT](../../internet-of-things/mqtt.md) |
| `/ip/cloud` | vpn-private-key, vpn-peer-private-key, private-key | [Back To Home](../../network-management/cloud/back-to-home.md) |
| `/ip/hotspot/profile` | mac-auth-password | [HotSpot](../../authentication-authorization-accounting/hotspot-captive-portal.md) |
| `/ip/hotspot/user` | password, otp-secret | [HotSpot](../../authentication-authorization-accounting/hotspot-captive-portal.md) |
| `/ip/ipsec/identity` | secret, password | [`/ip/ipsec/identity`](../../cli-reference/ip/ipsec/identity.md) |
| `/ip/ipsec/installed-sa` | auth-key, enc-key | [`/ip/ipsec/installed-sa`](../../cli-reference/ip/ipsec/installed-sa.md) |
| `/ip/ipsec/key` | key, passphrase | [`/ip/ipsec/key`](../../cli-reference/ip/ipsec/key.md) |
| `/ip/ipsec/peer` | ppk-secret | [`/ip/ipsec/peer`](../../cli-reference/ip/ipsec/peer.md) |
| `/ip/smb/users` | password | [SMB](../../storage/smb.md) |
| `/ip/socks/users` | password | [SOCKS](../../network-management/socks.md) |
| `/ip/ssh` | passphrase of the `export-host-key` and `import-host-key` commands | [Server host key](../../management-tools/ssh.md#server-host-key) |
| `/mpls/ldp/neighbor` | tcp-md5-key | [`/mpls/ldp/neighbor`](../../cli-reference/mpls/ldp/neighbor.md) |
| `/password` | old-password, new-password, confirm-new-password | [Change a password](../../authentication-authorization-accounting/user.md#change-a-password) |
| `/ppp/l2tp-secret` | secret | [`/ppp/l2tp-secret`](../../cli-reference/ppp/l2tp-secret.md) |
| `/ppp/secret` | password | [PPP AAA](../../authentication-authorization-accounting/ppp-aaa.md) |
| `/radius` | secret | [RADIUS](../../authentication-authorization-accounting/radius.md) |
| `/routing/bgp/connection` | tcp-md5-key | [`/routing/bgp/connection`](../../cli-reference/routing/bgp/connection.md) |
| `/routing/ospf/interface-template` | auth-key | [`/routing/ospf/interface-template`](../../cli-reference/routing/ospf/interface-template.md) |
| `/routing/rip/interface-template` | password | [`/routing/rip/interface-template`](../../cli-reference/routing/rip/interface-template.md) |
| `/routing/rip/keys` | key | [`/routing/rip/keys`](../../cli-reference/routing/rip/keys.md) |
| `/snmp/community` | authentication-password, encryption-password | [SNMP](../../diagnostics-monitoring-and-troubleshooting/snmp.md) |
| `/system/backup` | password | [Backup](backup.md) |
| `/system/license` | password | [CHR license levels](../routeros-licensing/chr/chr-licensing.md#chr-license-levels) |
| `/system/ntp/key` | key-val | [NTP](../../system-information-and-utilities/ntp.md) |
| `/system/package/local-update/mirror` | password | [Packages](../installation-and-upgrade/packages.md) |
| `/system/ssh-exec` | password | [Run remote commands from scripts](../../management-tools/ssh.md#run-remote-commands-from-scripts) |
| `/system/swos/password` | new-password, confirm-new-password | [`/system/swos/password`](../../cli-reference/system/swos/password.md) |
| `/tool/e-mail` | password | [Email](../../system-information-and-utilities/e-mail.md) |
| `/tool/romon`, `/tool/romon/port` | secrets | [RoMON](../../management-tools/romon.md) |
| `/tool/sms` | secret, sim-pin | [SMS](../../mobile-networking/sms.md) |
| `/tr069-client` | password, connection-request-password | [TR-069](../../management-tools/tr-069.md) |
| `/user` | password | [User](../../authentication-authorization-accounting/user.md) |
| `/user-manager` | password and otp-secret (users), shared-secret (routers), paypal-password and web-private-password (advanced settings) | [User Manager](../../authentication-authorization-accounting/user-manager.md) |
| `/zerotier` | identity | [ZeroTier](../../virtual-private-networks/zerotier.md) |
