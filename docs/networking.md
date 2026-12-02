# Networking & Security Responsibilities

| Component | CIDR / Rule | Responsibility |
| :--- | :--- | :--- |
| **VPC** | `10.20.0.0/16` | Isolated virtual network boundary. |
| **Public Subnet** | `10.20.1.0/24` | Address space for public-facing EC2 (`MapPublicIpOnLaunch` enabled). |
| **Internet Gateway** | Attached to VPC | Enables bidirectional internet connectivity for public IPs. |
| **Route Table** | `10.20.0.0/16 -> local`, `0.0.0.0/0 -> igw` | Directs non-local traffic out through the Internet Gateway. |
| **Security Group** | Inbound `TCP 80`; Outbound `All` | Stateful instance-level firewall permitting HTTP traffic. |
