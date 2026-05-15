# AWS Infrastructure Provisioning & Monitoring 🚀

This project demonstrates a complete DevOps workflow for provisioning cloud infrastructure and setting up a robust monitoring stack. 

## 🛠️ Technologies Used
* **Infrastructure as Code (IaC):** Terraform
* **Cloud Provider:** AWS (EC2, Security Groups)
* **Containerization:** Docker & Docker Compose
* **Monitoring & Observability:** Prometheus, Node Exporter, Grafana

## 📝 Project Overview
1. **Provisioning:** Used Terraform to automatically provision an AWS EC2 instance (`t3.micro`) and configure Security Groups to open necessary ports (22, 80).
2. **Deployment:** SSH'd into the server and deployed a multi-container Docker application using `docker-compose`.
3. **Monitoring:** * `Node Exporter` runs on the host to collect system metrics (CPU, RAM, Disk, Network).
   * `Prometheus` scrapes these metrics.
   * `Grafana` visualizes the data via a customized, real-time dark-themed dashboard.

## 🚀 How to Run
1. Initialize and apply Terraform:
   ```bash
   terraform init
   terraform apply
   
2. SSH into the EC2 instance and run Docker Compose:
    sudo docker-compose up -d
   
4. Access Grafana via http://<EC2_PUBLIC_IP> and import the Node Exporter Full dashboard (ID: 1860).
