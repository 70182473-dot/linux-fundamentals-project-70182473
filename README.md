Linux Fundamentals Semester Project
Deploy and Harden Your Portfolio Website on AWS

 Project Overview
This project demonstrates the deployment of a personal portfolio website on an AWS EC2 Ubuntu server using Docker and Nginx. It covers basic Linux administration, web hosting, automation, security hardening, and version control using Git and GitHub.

 Technologies Used
- AWS EC2
- Ubuntu Linux
- Docker
- Nginx
- HTML
- CSS
- Bash Scripting
- Git and GitHub

 Website Features
- Home page
- About page
- Projects page
- Contact page
- Skills section
- Responsive and user-friendly design
- Health status file (`health.txt`)

Project Structure
```text
linux-fundamentals-project/
│
├── site/
│   ├── index.html
│   ├── about.html
│   ├── projects.html
│   ├── contact.html
│   ├── style.css
│   └── health.txt
│
├── scripts/
│   ├── deploy.sh
│   ├── healthcheck.sh
│   └── backup.sh
│
├── evidence/
│
├── Dockerfile
└── .gitignore
```

 Docker Deployment
The website is packaged into a Docker image using Nginx Alpine.

```bash
docker build -t mysite:1.0 .
docker run -d --name myportfolio -p 80:80 mysite:1.0
```

 Automation
Bash scripts are used to:
- Deploy the website.
- Check website availability.
- Create backups of project files.

Cron jobs are configured to automate health checks and daily backups.

 Security Measures
- SSH root login disabled.
- Firewall configuration using UFW.
- Sensitive files excluded through `.gitignore`.
- Docker used to run the website in a container.

 Learning Outcomes
This project provides practical experience with Linux commands, AWS cloud infrastructure, Docker containerization, Bash scripting, automation, basic server security, and Git version contro
 Author
**Student ID:** 70182473  
**Department:** Intelligent Systems  
**Program:** BS Robotics and Artificial Intelligence  
**University:** University of Lahore

 Project Purpose
Submitted as part of the Linux Fundamentals course to demonstrate practical knowledge of Linux system administration and cloud-based website deployment.
