Q5 – High Level Architecture Diagram for Scalable Web Application

Explanation
This architecture is designed to support up to 10,000 concurrent users.  
User traffic enters through Route 53 and optionally passes through CloudFront for caching and improved global performance.  
Requests reach an Application Load Balancer deployed in public subnets.  
The ALB forwards traffic to an Auto Scaling Group of EC2 instances running inside private subnets across multiple Availability Zones.  
A multi-AZ RDS or Aurora database is used for persistent storage, while ElastiCache (Redis) is added for caching to reduce load on the database.  
Security groups and network ACLs enforce access restrictions between layers, and AWS WAF can be added for additional security.  
CloudWatch is used for logs, metrics, and monitoring of application health.

Architecture Diagram
The diagram is included in this folder as a PNG or PDF exported from draw.io.

Additional Notes
This diagram can also be committed to version control for reference during deployment and documentation.
