# dots

[Inspired](https://www.atlassian.com/git/tutorials/dotfiles)

See `installer` in the `dots/` folder

## Structure

Most of the dotfiles are in the bare repository, so they are
already a part of the real HOME directory

For other files that are copied into place, see `dots/`

## Notes

### Networking

A dummy interface called `dns0` is setup via either NetworkManager system-connection or ifupdown
The dummy interface lives on `169.254.53.35`
and can be used as the "inter container interface" mainly for things like using the host DNS caching

nftables rules live in `/etc/nftables.d/` that can be enabled with the `/etc/systemd/system/nft-table@.service`
to manage various "drop-in" tables

To make your own dummy interface:
```bash
$ nmcli connection add type dummy ifname <iface-name> con-name <connection-name> \
    ipv4.method manual ipv4.addresses 169.254.X.Y/24 \
    ipv4.never-default true \
    ipv6.method disabled
```

### Static IPv6

Add a Virtual IP to the router with an easy to remember IPv6 like
```md
Virtual IPs:

- Mode: IP Alias
- Interface: <interface>
- Address: fd12:3456:789a:<VLAN>::<HOST>/64
```

Then add a static route to the NetworkManager IPv6 connection
`sudo nmcli con mod <name> ipv6.method auto +ipv6.addresses fd12:3456:789a:<VLAN>::<HOST>/64`

Assume a vlan of 69 and a "host" IP of 137
`sudo nmcli con mod <name> ipv6.method auto +ipv6.addresses fd12:3456:789a:69::137/64`

You will need to "reapply" device settings
`sudo nmcli device reapply <interface>`

### Proxy

In many cases you should be able to use `proxybridge-gui` for complete, system wide proxy
without individual application configuration.

#### RDP

- You can use RDP over the proxy by creating an SSH tunnel on the machine and then forwarding client to that
  - Do not use the SSH tunnel settings your RDP client (remmina/krdc)
  - Make sure you have "codecs-extra" installed, or else black screen

#### Setup the SSH tunnel outside of the flatpak

- Make sure you have `socat` installed, or `proxytunnel`
- Make sure you have an SSH config entry for `<ssh-destination>` that includes either of these lines
  - This example is assuming you are using `TetherFuseNet`

```bash
ProxyCommand /usr/bin/proxytunnel -q -p 192.168.49.1:8228 -d %h:%p
ProxyCommand /usr/bin/socat STDIO PROXY:192.168.49.1:%h:%p,proxyport=8228
```

Then open the SSH tunnel

```bash
$ ssh -L 11569:myhost:3389 myuser@myhost
```

And then setup a connection in Remmina/KRDC that targets `127.0.0.1:11569` for the server
instead of whatever the remote RDP server at `myhost` would usually be.

### Fonts

I code with a monospace Comic Sans like font. Yes, I am serious.  
Currently I'm using a fork of "Comic Shanns", found here on github:  
[you have been warned](https://github.com/ryanoasis/nerd-fonts/tree/master/src/unpatched-fonts/ComicShannsMono)

### Overclocking / Undervolting

#### GPU

I use LACT for AMD GPU overclocking and undervolting
Be sure to setup the daemon for usage by creating the `lact` group and
specifying the group in `/etc/lact/config.yaml`

#### CPU

For CPU clocking, I use my own developed utility called `pstate-frequency`
For thermal based clocking, I use my own developed utility called `thrapl`

### Firmware Update

#### Linux

I prefer `fwupd` and using the `org.gnome.Firmware` flatpak for the frontend.
To enable `fwupd.service`, you may wish to mask `passim.service`, which
for example reports problems on my machine and prevents fwupd from running.

Running `fwupdmgr upgrade` may lead to errors like "read-only filesystem" even though efivars is rw
This is because fwupdmgr runs in a namespace, use `fwupdtool` to run directly as your user.

#### OPNsense

See the following:
https://forum.opnsense.org/index.php?PHPSESSID=6t495rgeffabnr335eigncfkco&topic=48695.30
https://github.com/nightcomdev/opnsense/tree/main/i226-firmware-upgrade

The current device used requires the 2MB version

### FS performance

Enable [fast_commit for ext4](https://wiki.archlinux.org/title/Ext4#Enabling_fast_commit_in_existing_filesystems)
Disable [crypt workqueues](https://wiki.archlinux.org/title/Dm-crypt/Specialties)

## License

GPLv2

```
  The GPLv2 License

    Copyright (C) 2023  pyamsoft

    This program is free software; you can redistribute it and/or modify
    it under the terms of the GNU General Public License as published by
    the Free Software Foundation; either version 2 of the License, or
    (at your option) any later version.

    This program is distributed in the hope that it will be useful,
    but WITHOUT ANY WARRANTY; without even the implied warranty of
    MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
    GNU General Public License for more details.

    You should have received a copy of the GNU General Public License along
    with this program; if not, write to the Free Software Foundation, Inc.,
    51 Franklin Street, Fifth Floor, Boston, MA 02110-1301 USA.
```
