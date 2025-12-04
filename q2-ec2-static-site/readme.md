Q2 – EC2 Static Resume Website Hosting

Explanation
I launched a free tier EC2 instance inside the public subnet created in the networking task.  
A security group was configured to allow HTTP traffic on port 80 from anywhere and SSH access only when needed.  
Nginx was installed on the instance using user data, and my resume was placed in the default Nginx directory so that it is served as a static website.  
The instance is assigned a public IP, allowing the site to be accessed directly from any browser.  
Basic hardening steps included restricting SSH, enabling only required ports, and keeping the instance updated.

Screenshots Included
1. EC2 instance showing running status  
2. Security group inbound rules  
3. Browser screenshot showing the resume hosted on Nginx  

Terraform Code
The Terraform script and user data used to configure the EC2 instance are available in the main.tf file in this folder.
