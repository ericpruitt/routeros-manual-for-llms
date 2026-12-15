# Installation and Upgrade

> Install RouterOS on MikroTik devices, x86 computers and virtual machines (CHR), add and remove packages, upgrade or downgrade RouterOS, and manage the RouterBOOT boot loader.

# Installation and Upgrade

These pages explain how to install RouterOS, keep it up to date and recover a device that does not start.

| Task | Page | Menu |
| :-- | :-- | :-- |
| Reinstall RouterOS on a MikroTik device or recover one that does not start | [Netinstall](installation-and-upgrade/netinstall.md) | `/tool/netinstall` |
| Install RouterOS on an x86 computer | [x86 Installation](installation-and-upgrade/install/x86-installation.md) | |
| Run RouterOS as a virtual machine or a cloud instance | [CHR: Installation](installation-and-upgrade/install/chr-installation.md) | |
| Install, disable, uninstall or downgrade packages | [Packages](installation-and-upgrade/packages.md) | `/system/package` |
| Upgrade RouterOS from the router or from package files | [Upgrade](installation-and-upgrade/upgrade.md) | `/system/package/update` |
| Upgrade the boot loader, use the reset button or the serial console | [RouterBOOT](installation-and-upgrade/routerboot.md) | `/system/routerboard` |

- [Install](installation-and-upgrade/install/chr-installation.md): 2 items
- [Upgrade](installation-and-upgrade/upgrade.md): Upgrade RouterOS from the router with check-for-updates and the release channels (long-term, stable, testing, development), upgrade from uploaded package files, automate upgrades with the scheduler, troubleshoot the connection to the upgrade server, and upgrade several routers from a local source.
- [Netinstall](installation-and-upgrade/netinstall.md): 3 items
- [Packages](installation-and-upgrade/packages.md): RouterOS features come in packages (.npk files): the routeros package and optional extra packages such as container, wifi-qcom or user-manager. Install, disable, uninstall and downgrade packages from the router or from uploaded files, and find which packages exist for each architecture.
- [RouterBOOT](installation-and-upgrade/routerboot.md): RouterBOOT is the boot loader of MikroTik hardware: the main and backup loaders, the reset button functions, the RouterBOOT setup menu on the serial console and its options, and how to check and upgrade the RouterBOOT version from RouterOS.
