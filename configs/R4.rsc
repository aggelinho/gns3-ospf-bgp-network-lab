# 2026-08-27 16:01:34 by RouterOS 7.16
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
/port
set 0 name=serial0
/routing bgp template
add as=10946 name=bgp-template output.redistribute=connected,static,ospf,bgp router-id=10.255.255.4 routing-table=main
/routing ospf instance
add disabled=no name=default originate-default=always redistribute=connected,ospf,bgp router-id=10.255.255.4
/routing ospf area
add disabled=no instance=default name=backbone2
/ip address
add address=10.255.255.4 interface=loopback0 network=10.255.255.4
add address=192.168.5.2/30 interface=ether1 network=192.168.5.0
add address=109.46.9.1/30 interface=ether2 network=109.46.9.0
add address=109.46.9.5/30 interface=ether3 network=109.46.9.4
/ip dhcp-client
add interface=ether1
/routing bgp connection
add connect=yes keepalive-time=1m listen=yes local.port=179 .role=ebgp name=toR1 output.default-originate=if-installed remote.address=192.168.5.1 .as=10846 .port=179 templates=bgp-template
/routing ospf interface-template
add area=backbone2 disabled=no networks=10.255.255.4/32
add area=backbone2 disabled=no networks=109.46.9.0/30
add area=backbone2 disabled=no networks=109.46.9.4/30
/system identity
set name=R4
/system note
set show-at-login=no
