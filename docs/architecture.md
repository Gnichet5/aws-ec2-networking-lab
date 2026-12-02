# Architecture — AWS EC2 & Networking Lab

## Traffic Flow
1. **HTTP Client** sends a request to `http://<EC2_PUBLIC_IP>:80`.
2. **Internet Gateway (IGW)** routes public traffic into VPC `10.20.0.0/16`.
3. **Route Table** associated with subnet `10.20.1.0/24` matches `0.0.0.0/0 -> igw-id` for return traffic.
4. **Security Group** (stateful firewall at ENI level) permits inbound `TCP 80` and allows the stateful return response.
5. **EC2 Instance** running Apache (`httpd`) serves the HTTP `200 OK` page.

## Administrative Access (AWS Systems Manager Session Manager)
- **No SSH (`TCP 22`):** No bastion host or inbound SSH rule is required.
- **Prerequisites:**
  1. EC2 instance has an IAM Instance Profile with `AmazonSSMManagedInstanceCore`.
  2. `amazon-ssm-agent` is running on the instance.
  3. Outbound HTTPS (`TCP 443`) is allowed so the SSM agent can reach AWS Systems Manager endpoints.
