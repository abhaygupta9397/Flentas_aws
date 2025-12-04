Q3 – High Availability Architecture with ALB and Auto Scaling Group

Explanation
I migrated the web setup to a highly available architecture by placing the application servers in private subnets and exposing the application through an Application Load Balancer.  
The ALB is deployed in public subnets and receives traffic on port 80. It forwards requests to a target group attached to an Auto Scaling Group.  
The Auto Scaling Group launches EC2 instances across both private subnets to ensure availability across multiple Availability Zones.  
Instances do not have public IPs and use the NAT Gateway for outbound internet access.  
Security groups restrict access so that only the ALB can reach the EC2 instances, improving security.

Screenshots Included
1. ALB configuration and listeners  
2. Target group showing registered instances and health checks  
3. Auto Scaling Group details  
4. EC2 instances launched by the ASG  

Terraform Code
The complete Terraform configuration for the ALB, target group, launch template, and Auto Scaling Group is available in the main.tf file in this folder.
