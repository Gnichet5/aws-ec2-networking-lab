# Connectivity Troubleshooting

## Connection Timeout vs. Connection Refused

| Symptom | Likely Layer | Common Causes in AWS | How to Fix |
| :--- | :--- | :--- | :--- |
| **Connection timed out** | Network / Firewall | Missing IGW, missing `0.0.0.0/0 -> igw` route, Security Group missing inbound `TCP 80`, NACL blocking ephemeral ports, or no public IP. | Verify IGW, Route Table, SG inbound rule, and NACL. |
| **Connection refused** | OS / Application | Packets reached the EC2 instance, but no process is listening on port `80` (`httpd` stopped, crashed, or bound to `127.0.0.1`). | Connect via Session Manager, run `systemctl status httpd` and `ss -tlnp`. |

## Network Reachability ≠ Healthy Application
Passing a VPC/Route/Security Group check only proves packets can arrive. Always verify the application process (`systemctl is-active httpd`) and HTTP response (`curl -i http://127.0.0.1:80`).
