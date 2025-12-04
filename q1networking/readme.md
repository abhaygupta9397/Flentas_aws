I created one VPC with CIDR 10.0.0.0/16 to have plenty of address space.
Inside it, I created 2 public subnets and 2 private subnets across 2 AZs for high availability.
Public subnets: 10.0.1.0/24 (AZ-a) and 10.0.2.0/24 (AZ-b) – these host internet-facing resources like ALB/EC2.
Private subnets: 10.0.101.0/24 (AZ-a) and 10.0.102.0/24 (AZ-b) – these host app servers and DB, isolated from direct internet access.
An Internet Gateway gives outbound internet to public subnets, and a NAT Gateway in a public subnet allows private subnets to reach the internet securely for updates, without exposing them publicly.

CIDR choices (explicit):

VPC: 10.0.0.0/16

Public Subnet 1: 10.0.1.0/24

Public Subnet 2: 10.0.2.0/24

Private Subnet 1: 10.0.101.0/24

Private Subnet 2: 10.0.102.0/24

They’re /24s, non-overlapping, easy to remember, and separated logically (1–2 for public, 101–102 for private).