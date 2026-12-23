# University Tech Fest - Infrastructure as Code (IaC)

## Design Decisions (Open-Ended Part)
1. **Network Design:** VPC CIDR `10.0.0.0/16` with two public subnets (`10.0.1.0/24` and `10.0.2.0/24`) in two different Availability Zones for high availability behind an AWS Application Load Balancer (ALB).
2. **Web Server & File Deployment:** Used **Nginx** because it is lightweight and fast. Website files are deployed using Ansible's `template` module (`.j2`) so each server dynamically displays its own `ansible_hostname`.
3. **Security & Cost Optimization:**
   - SSH (port 22) restricted to admin's IP only (`var.my_ip`).
   - `.gitignore` excludes `.tfstate`, `.terraform/`, and `.pem` private keys.
   - Remote state stored safely in an **S3 bucket**.
   - Used free-tier `t2.micro` instances with `Project = TechFest` tags.
   - `terraform destroy` tears down everything after the event to stop billing.
4. **Extra Feature:** Added a **GitHub Actions workflow** (`.github/workflows/terraform-validate.yml`) that automatically runs `terraform validate` on every push.

## How to Run
1. `cd terraform && terraform init && terraform apply -var="my_ip=YOUR_IP/32" -var="key_name=YOUR_KEY"`
2. Copy the output IPs into `ansible/inventory.ini`.
3. `cd ../ansible && ansible all -i inventory.ini -m ping`
4. `ansible-playbook -i inventory.ini playbook.yml`
5. Open the `load_balancer_dns` in your browser and refresh to see hostnames change.
6. Run `ansible-playbook -i inventory.ini playbook.yml` again to verify `changed=0` (idempotency).
7. Clean up: `cd ../terraform && terraform destroy -var="my_ip=YOUR_IP/32" -var="key_name=YOUR_KEY"`
