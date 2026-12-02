# Cost Management & Teardown

To avoid ongoing EC2 or Elastic IP charges after completing the lab:

1. **Terminate EC2 instance** (`aws ec2 terminate-instances --instance-ids <INSTANCE_ID>`).
2. **Release any unattached Elastic IPs** (if allocated).
3. **Delete custom Security Group** (after ENI is released).
4. **Detach and delete Internet Gateway**.
5. **Delete Public Subnet and custom Route Table**.
6. **Delete VPC (`10.20.0.0/16`)**.
