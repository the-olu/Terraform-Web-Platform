# Multi-Environment Web Application Infrastructure on Azure

This project demonstrates how to build a **production-ready Python Flask web application** deployed on **Azure** using a modular **Terraform** setup. The infrastructure supports **multiple environments** (Dev & Prod) and **auto-scaling** to handle varying workloads.



---

## 🚀 Features

- **Multi-Environment Setup:** Separate configurations for Dev and Prod.
- **Modular Terraform Structure:**
  - **Networking Module:** Virtual Network, Subnets, NAT Gateway, NSGs.
  - **Compute Module:** VM Scale Sets (VMSS), Application Gateway, Load Balancing.
  - **Database Module:** Azure Database for MySQL.
- **Auto-Scaling:** VMSS scales automatically based on workload.
- **Secure Networking:** Private subnets with NAT Gateway and isolated resources.
- **Automated VM Provisioning:** Bootstrap Flask app via `userdata.tpl`.
- **Environment Management:** Deploy different environments using `terraform apply -var-file=terraform.tfvars`.

---

## 📂 Project Structure
```
Terraform-Web-Platform/
├── Environments/           
│   ├── Dev/                
│   │   ├── main.tf          
│   │   ├── provider.tf         
│   │   ├── terraform.tfvars    
│   │   ├── variables.tf       
│   │   └── outputs.tf           
│   └── Prod/               
│       ├── main.tf
│       ├── provider.tf
│       ├── terraform.tfvars
│       ├── variables.tf
│       └── outputs.tf
├── modules/               
│   ├── networking/          
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   ├── compute/               
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   ├── outputs.tf
│   │   └── userdata.tpl       
│   └── database/               
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf
├── app/                         
│   ├── app.py                 
│   ├── requirements.txt      
├── .gitignore
├── LICENSE
└── README.md
```


Azure Requirements:
Azure Subscription with contributor permissions

Service Principal for Terraform authentication

Sufficient quotas for resources being deployed

##  Getting Started

## 1. Clone the Repository

```bash
git clone https://github.com/the-olu/Terraform-Web-Platform

cd Terraform-Web-Platform
```
## 2. Install Prerequisites
Terraform

Azure CLI

Python version (latest)

Login to Azure:

```
az login

```

## 3. Environment Setup

### Set environment variables
```
export ARM_SUBSCRIPTION_ID="your-subscription-id"
export ARM_TENANT_ID="your-tenant-id"
export ARM_CLIENT_ID="your-client-id"
export ARM_CLIENT_SECRET="your-client-secret"

# Initialize Terraform for development environment
cd environments/dev
terraform init
```


### 4. To show the resources in your configurations.

```
terraform plan
```

### 5. Deploy Infrastructure

```

terraform apply -auto-approve
```

![Terraform apply successfully](./Images/Tf-Apply-success-dev-env.png)

### 6. Access the App
After deployment, Terraform outputs the following.
```
app_gateway_public_ip = "4.221.60.165"

app_url = "http://4.221.60.165"

db_fqdn = "mysql-prodappdb.mysql.database.azure.com"

```

Open it in your browser to access the Flask application using the app_url:

![Web Page](./Images/app-url-page-dev.png)

The screenshot shows the deployed resources on the Azure Portal after terraform completes deployment in the new resource group.

![Terraform apply successfully](./Images/azure-portal-dev-env-deploy.png)

## Database Test

### Test MySQL Connection from VMSS 

After deploying the terraform modules, i ran a quick db test from one of my vmss instance

```
ssh azureuser@<vm-ip>
```

![Database Server Test](./Images/DB-test-dev-env-from-jumpbox.png)



## Production Environment Setup

I created separate environments using Terraform modules to keep my code organized and reusable.

### 1. Initialize Terraform for production environment
```
cd Environments/Prod
terraform init
```


### 2. To show the resources in your configurations.

```
terraform plan
```

### 3. Deploy Infrastructure

```
terraform apply -auto-approve
```

![Terraform apply successfully](./Images/Tf-Apply-success-prod-env.png)

### 4. Access the App
After deployment, Terraform outputs the following.

Open it in your browser to access the Flask application using the app_url:

![Web Page](./Images/app-url-page-prod.png)

The screenshot shows the deployed resources on the Azure Portal after terraform completes deployment in the new resource group.

![Terraform apply successfully](./Images/rg-created-prod.png)

## Database Test

### Test MySQL Connection from VMSS 

After deploying the terraform modules, i ran a quick db test from one of my vmss instance

```
ssh azureuser@<vm-ip>
```

![Database Server Test](./Images/DB-test-prod-from-jumpbox.png)


🧩 How It Works

Networking: Sets up secure Virtual Network with public/private subnets, NAT Gateway, and route tables.

Compute: VM Scale Set (VMSS) behind an Application Gateway ensures high availability and auto-scaling.

Database: Azure Database for MySQL in private subnets with automated backups.

User Data: userdata.tpl bootstraps each VM with Python, dependencies, and the Flask app.

🛠️ Development vs Production
Dev Environment: Smaller VMs, fewer instances, cost-efficient.

Prod Environment: Larger VMs, multiple instances, auto-scaling enabled.

Deploy by navigating to the respective environments/ folder.

📊 Monitoring & Scaling
VMSS auto-scales based on CPU utilization.

Logs and metrics available in Azure Monitor.

📌 Future Improvements
Implement CI/CD pipelines (GitHub Actions / Azure DevOps)

Add monitoring/alerting via Application Insights

Integrate Azure Key Vault for secret management for best practices.

I went ahead to clean out the resources group by running:
```
terraform destroy
```

