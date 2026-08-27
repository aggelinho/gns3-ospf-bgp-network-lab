# 2026-08-27 16:02:16 by RouterOS 7.16
/interface bridge
add name=loopback0
/interface ethernet
set [ find default-name=ether1 ] disable-running-check=no
set [ find default-name=ether2 ] disable-running-check=no
set [ find default-name=ether3 ] disable-running-check=no
set [ find default-name=ether4 ] disable-running-check=no
set [ find default-name=ether5 ] disable-running-check=no
set [ find default-name=ether6 ] disable-running-check=no
set [ find default-name=ether7 ] disable-running-check=no
set [ find default-name=ether8 ] disable-running-check=no
/ip pool
add name=dhcp-pool2 ranges=109.46.9.14
/ip dhcp-server
add address-pool=dhcp-pool2 interface=ether3 name=dhcp2
/port
set 0 name=serial0
/routing ospf instance
add disabled=no name=default originate-default=if-installed redistribute=connected,ospf,bgp router-id=10.255.255.5
/routing ospf area
add disabled=no instance=default name=backbone2
/ip address
add address=10.255.255.5 interface=loopback0 network=10.255.255.5
add address=109.46.9.2/30 interface=ether1 network=109.46.9.0
add address=109.46.9.9/30 interface=ether2 network=109.46.9.8
add address=109.46.9.13/30 interface=ether3 network=109.46.9.12
/ip dhcp-client
add interface=ether1
/ip dhcp-server network
add address=109.46.9.12/30 dns-server=8.8.8.8 gateway=109.46.9.13
/routing ospf interface-template
add area=backbone2 disabled=no networks=10.255.255.5/32
add area=backbone2 disabled=no networks=109.46.9.0/30
add area=backbone2 disabled=no networks=109.46.9.8/30
/system identity
set name=R5
/system note
set show-at-login=no
