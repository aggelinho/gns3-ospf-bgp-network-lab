# GNS3 OSPF & BGP Network Lab

A multi-router networking lab built in **GNS3** using **MikroTik RouterOS 7.16** and **Debian Linux**, demonstrating dynamic intra-domain routing with **OSPF** and inter-domain route exchange with **eBGP**.

## Overview

The lab is divided into two autonomous systems:

- **AS10846** — R1, R2 and R3
- **AS10946** — R4, R5 and R6

Each AS uses a **triangular OSPF topology** to provide multiple routing paths. The two routing domains are interconnected through an **eBGP session between R1 and R4**.

Two Debian hosts sit behind **R2** and **R5** respectively and obtain their addresses through **DHCP**. **R1** also connects to the GNS3 NAT node and performs **source NAT** for external connectivity.

## Screenshots

### Full Topology

![Full GNS3 topology](docs/screenshots/topology.png)

### End-to-End Traceroute: Debian 1 → Debian 2

![Traceroute from Debian12.6-1 to Debian12.6-2](docs/screenshots/traceroute-debian1-to-debian2.png)

### End-to-End Traceroute: Debian 2 → Debian 1

![Traceroute from Debian12.6-2 to Debian12.6-1](docs/screenshots/traceroute-debian2-to-debian1.png)

## Architecture

```text
Debian 1 (108.46.9.14)
        |
       R2
      /  \
     R1--R3
      |
      | eBGP
      |
     R4--R6
      \  /
       R5
        |
Debian 2 (109.46.9.14)
```

More addressing details are available in [docs/topology.md](docs/topology.md).

## Routing Design

### AS10846

OSPF area: `backbone`

| Router | Router ID | Role |
| --- | --- | --- |
| R1 | `10.255.255.1` | OSPF router, eBGP border router, NAT gateway |
| R2 | `10.255.255.2` | OSPF router, DHCP server and Debian LAN gateway |
| R3 | `10.255.255.3` | OSPF transit / redundant path |

### AS10946

OSPF area: `backbone2`

| Router | Router ID | Role |
| --- | --- | --- |
| R4 | `10.255.255.4` | OSPF router and eBGP border router |
| R5 | `10.255.255.5` | OSPF router, DHCP server and Debian LAN gateway |
| R6 | `10.255.255.6` | OSPF transit / redundant path |

### eBGP Interconnection

```text
R1
AS10846
192.168.5.1/30
     |
     | eBGP
     |
192.168.5.2/30
AS10946
R4
```

## Verification Results

### OSPF

R1 established full OSPF adjacencies with:

- R2 — `10.255.255.2`
- R3 — `10.255.255.3`

R4 established full OSPF adjacencies with:

- R5 — `10.255.255.5`
- R6 — `10.255.255.6`

Equal-cost OSPF routes were also observed inside both routing domains, demonstrating path redundancy.

### BGP

The R1 ↔ R4 session was verified as:

```text
AS10846 <-> AS10946
State: Established
```

R1 learned the AS10946 loopback and internal prefixes through BGP, while R4 learned the AS10846 prefixes and default route through BGP.

### End-to-End Connectivity

Debian 1 (`108.46.9.14`) successfully reached Debian 2 (`109.46.9.14`) with **0% packet loss**.

Observed path:

```text
108.46.9.14
 -> 108.46.9.13  (R2)
 -> 108.46.9.1   (R1)
 -> 192.168.5.2  (R4)
 -> 109.46.9.2   (R5)
 -> 109.46.9.14  (Debian 2)
```

The reverse direction was also verified with **0% packet loss**:

```text
109.46.9.14
 -> 109.46.9.13  (R5)
 -> 109.46.9.1   (R4)
 -> 192.168.5.1  (R1)
 -> 108.46.9.2   (R2)
 -> 108.46.9.14  (Debian 1)
```

Full verification outputs are stored under [`docs/verification/`](docs/verification/).

## DHCP

R2 provides the first Debian host with:

```text
Network: 108.46.9.12/30
Gateway: 108.46.9.13
Client:  108.46.9.14
DNS:     8.8.8.8
```

R5 provides the second Debian host with:

```text
Network: 109.46.9.12/30
Gateway: 109.46.9.13
Client:  109.46.9.14
DNS:     8.8.8.8
```

## NAT

R1 connects to the GNS3 NAT node through `ether1` and performs source NAT using masquerading.

## Router Configurations

Sanitized RouterOS exports are provided under [`configs/`](configs/):

```text
R1.rsc
R2.rsc
R3.rsc
R4.rsc
R5.rsc
R6.rsc
```

## GNS3 Project

The lightweight topology descriptor is included at:

```text
gns3/ospf-bgp-network-lab.gns3
```

The original portable project is intentionally not committed because it contains large QEMU virtual disks and appliance state.

To reproduce the lab, install compatible MikroTik CHR and Debian appliances in GNS3 and use the provided topology/configuration files as reference.

## Repository Structure

```text
gns3-ospf-bgp-network-lab/
├── configs/
│   ├── R1.rsc
│   ├── R2.rsc
│   ├── R3.rsc
│   ├── R4.rsc
│   ├── R5.rsc
│   └── R6.rsc
├── docs/
│   ├── topology.md
│   ├── screenshots/
│   └── verification/
├── gns3/
│   └── ospf-bgp-network-lab.gns3
├── .gitignore
└── README.md
```

## Technologies

- GNS3
- MikroTik RouterOS 7.16
- MikroTik CHR
- OSPF
- BGP / eBGP
- IPv4 subnetting
- DHCP
- NAT
- Debian Linux
- QEMU
- TCP/IP routing

## Portfolio Highlights

This project demonstrates:

- Multi-router network design
- Dynamic routing with OSPF
- eBGP peering between autonomous systems
- Route redistribution and default-route propagation
- Equal-cost routing / redundancy
- DHCP-based host configuration
- End-to-end troubleshooting with `ping` and `traceroute`
- Routing-table and neighbor-state analysis
- GNS3 and MikroTik RouterOS administration

## Author

**George Aggelis**  
GitHub: [@aggelinho](https://github.com/aggelinho)
