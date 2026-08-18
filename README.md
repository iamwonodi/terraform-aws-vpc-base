# terraform-aws-vpc-base

Reusable Terraform module for creating a foundational AWS VPC with a four-tier subnet architecture.

The module creates:

- VPC
- Internet Gateway
- Public subnets
- Private subnets
- Internal subnets
- Isolated subnets

The module intentionally does not create route tables, NAT gateways, Network ACLs, or security groups. Those networking and security controls can be layered on top by consuming modules.

## Architecture

```text
                           VPC
                            |
                    Internet Gateway
                            |
       +--------------------+--------------------+
       |                    |                    |
      AZ-A                 AZ-B                 AZ-C
       |                    |                    |
  +----+----+          +----+----+          +----+----+
  |    |    |          |    |    |          |    |    |
 Pub  Priv Internal    Pub  Priv Internal    Pub  Priv Internal
  |         |           |         |           |         |
 Isolated              Isolated              Isolated


MORE

Subnet Tiers
Public

Public subnets have:

map_public_ip_on_launch = true

Resources launched into these subnets can receive public IPv4 addresses.

Internet connectivity still depends on appropriate route table configuration.

Private

Private subnets do not automatically assign public IPv4 addresses.

They are intended for workloads that should not be directly exposed to the public internet.

Internet access, if required, must be provided through routing infrastructure such as a NAT Gateway.

Internal

Internal subnets provide an additional non-public subnet tier for application or database workloads.

The module does not impose routing behavior on these subnets.

Isolated

Isolated subnets provide a dedicated subnet tier for highly restricted workloads.

The module does not create routes or security controls, so actual network isolation must be implemented by the consuming configuration.

Requirements

Name

	

Version




Terraform

	

>= 1.6.0




AWS Provider

	

>= 6.0,