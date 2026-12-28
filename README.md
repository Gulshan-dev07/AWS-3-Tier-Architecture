# AWS 3-Tier Architecture Project

## 1. Create VPC
Create a custom VPC for the 3-Tier Architecture.

## 2. Create 6 Subnets
- 2 Public Subnets – Web Server
- 2 Private Subnets – App Server
- 2 Private Subnets – Database

## 3. Create Route Tables
- Public Route Table
- Private Route Table
- Database Route Table

## 4. Create Security Groups
- WebServer-SG
- AppServer-SG
- DB-SG

Task: Create Five Security Groups.

## 5. Create Route 53 Hosted Zone
Create a Hosted Zone and configure domain name servers.

## 6. Validate ACM Certificate
Request an SSL Certificate and validate it using Route 53.

## 7. Create RDS
- Create DB Subnet Group.
- Launch MySQL RDS in private subnets.

## 8. Create Web Server EC2
Launch EC2 in the public subnet.

## 9. Create App Server EC2
Launch EC2 in the private subnet.

## 10. Connect to App Server

```bash
chmod 400 Devops.pem
ssh -i Devops.pem ec2-user@<APP-SERVER-IP>
```

## 11. Setup Database

```bash
sudo yum install mysql-server
mysql -h <tierdb.cpk8oagkgyaz.ap-south-1.rds.amazonaws.com> -P 3306 -u <tierdatabase> -p
```

Execute SQL commands from `commands.sql`.

## 12. Setup App Server

```bash
sudo yum install python3 python3-pip -y
pip3 install flask mysql-connector-python
python3 app.py
```

## 13. Setup Web Server

```bash
sudo yum install httpd -y
sudo service httpd start
cd /var/www/html/
```

Deploy `index.html`, `styles.css` and `script.js`.

## 14. Create Application Load Balancers
- Backend ALB – App Server Target Group (Port 5000).
- Frontend ALB – Web Server Target Group (Port 80).
- Configure health checks.

## 15. Configure Route 53
Create an Alias A Record pointing to Frontend ALB.

## 16. Attach ACM Certificate
Configure HTTPS Listener (Port 443) and attach ACM Certificate.

---

---

## Project Outcome

Successfully implemented an AWS 3-Tier Web Application using AWS services, Python Flask, HTML, CSS, JavaScript and MySQL.

## Author

**Gulshan Kumar E.S.**

GitHub: https://github.com/gulshan-dev07


