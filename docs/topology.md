# Network Topology

## Topology Screenshot

![Full GNS3 topology](screenshots/topology.png)

## Addressing Plan

| Link / Network | Addressing |
| --- | --- |
| R1 loopback | `10.255.255.1/32` |
| R2 loopback | `10.255.255.2/32` |
| R3 loopback | `10.255.255.3/32` |
| R4 loopback | `10.255.255.4/32` |
| R5 loopback | `10.255.255.5/32` |
| R6 loopback | `10.255.255.6/32` |
| R1–R2 | `108.46.9.0/30` |
| R1–R3 | `108.46.9.4/30` |
| R2–R3 | `108.46.9.8/30` |
| Debian 1 LAN | `108.46.9.12/30` |
| eBGP R1–R4 | `192.168.5.0/30` |
| R4–R5 | `109.46.9.0/30` |
| R4–R6 | `109.46.9.4/30` |
| R5–R6 | `109.46.9.8/30` |
| Debian 2 LAN | `109.46.9.12/30` |
