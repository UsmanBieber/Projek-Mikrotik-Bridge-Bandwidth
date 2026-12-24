# 2026-12-16 12:35:24 by RouterOS 7.22
# software id = 5JIU-P71B
#
# model = RB941-2nD
# serial number = 93710A2D28CF
/interface bridge
add name="Bridge mikrotik"
/interface wireless
set [ find default-name=wlan1 ] ssid=MikroTik
/interface wireless security-profiles
set [ find default=yes ] supplicant-identity=MikroTik
/interface bridge port
add bridge="Bridge mikrotik" interface=ether2
add bridge="Bridge mikrotik" interface=ether3
add bridge="Bridge mikrotik" interface=ether4
/ip address
add address=192.168.10.1/28 interface=ether2 network=192.168.10.0
add address=192.168.20.1/26 interface="Bridge mikrotik" network=192.168.20.0
/ip dhcp-client
add interface=ether1 name=client1
/ip dns
set allow-remote-requests=yes
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/queue simple
add max-limit=10M/20M name=Total-Bandwidth-LAN queue=\
    pcq-upload-default/pcq-download-default target=192.168.20.0/26
add limit-at=1M/2M max-limit=2M/5M name=Limit-Klien-1 parent=\
    Total-Bandwidth-LAN target=192.168.20.2/32
