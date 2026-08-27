# 2026-08-27 15:56:23 by RouterOS 7.16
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
add as=10846 name=bgp-template output.redistribute=connected,static,ospf,bgp router-id=10.255.255.1 routing-table=main
/routing ospf instance
add disabled=no name=default originate-default=if-installed redistribute=connected,ospf,bgp router-id=10.255.255.1
/routing ospf area
add disabled=no instance=default name=backbone
/ip address
add address=10.255.255.1 interface=loopback0 network=10.255.255.1
add address=108.46.9.1/30 interface=ether2 network=108.46.9.0
add address=108.46.9.5/30 interface=ether3 network=108.46.9.4
add address=192.168.5.1/30 interface=ether4 network=192.168.5.0
/ip dhcp-client
add interface=ether1
/ip firewall nat
add action=masquerade chain=srcnat out-interface=ether1
/routing bgp connection
add connect=yes keepalive-time=1m listen=yes local.port=179 .role=ebgp name=toR4 output.default-originate=if-installed remote.address=192.168.5.2 .as=10946 .port=179 templates=bgp-template
/routing ospf interface-template
add area=backbone disabled=no networks=10.255.255.1/32
add area=backbone disabled=no networks=108.46.9.0/30
add area=backbone disabled=no networks=108.46.9.4/30
/system identity
set name=R1
/system note
set show-at-login=no
