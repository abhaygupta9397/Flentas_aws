Q4 – AWS Billing and Free Tier Monitoring

Explanation
Cost monitoring is important for beginners because it prevents accidental charges when resources are left running.  
Many users forget to delete instances, NAT gateways, or load balancers, which can quickly increase the monthly bill.  
Billing alarms help track spending in real time by sending an email when the estimated charges cross a set threshold.  
Free Tier usage alerts also notify when services are close to exceeding the free limits, which helps in avoiding unexpected costs.  

What usually causes sudden high AWS bills
Leaving NAT Gateways, Load Balancers, or large EC2 instances running.  
High data transfer usage.  
Running services in multiple regions unintentionally.  
Storing large amounts of data in S3 or using RDS in non-free-tier sizes.

Screenshots Included
1. CloudWatch billing alarm created at INR 100  
2. Free Tier usage alert page showing that alerts are enabled  

Terraform Code
The billing alarm Terraform configuration is included in the main.tf file in this folder.
