# Terraform + Ansible Backup Nginx DR

Portfolio project that demonstrates backup, restore, and disaster recovery for a small production-style workload.

## What This Project Shows

- Provisioning AWS infrastructure with Terraform
- Configuring Linux hosts with Ansible
- Automated backups with `restic` to S3
- Recovery workflow for restoring application data
- Disaster recovery promotion for a standby node

## Architecture

- `primary` EC2 instance runs the application and writes data under `/opt/demo-app`
- `dr` EC2 instance stays warm and can be promoted during failure
- Backups are stored in an encrypted S3 bucket
- IAM instance profile gives hosts scoped S3 access
- Security group allows SSH and HTTP

## Repository Layout

- `terraform/` provisions VPC networking, EC2, IAM, and the backup bucket
- `ansible/` configures packages, app files, backup scripts, restore logic, and DR promotion
- Backup script source lives in `ansible/roles/backup/templates/backup-demo-app.sh.j2`
- Ansible deploys that script to `/usr/local/bin/backup-demo-app.sh` on the Linux hosts

## Terraform Workflow

```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
terraform init
terraform plan
terraform apply
```

After apply, note the public IP outputs and update the Ansible inventory.

## Ansible Workflow

```bash
cd ansible
cp group_vars/all.example.yml group_vars/all.yml
ansible-playbook -i inventories/dev/hosts.yml playbooks/site.yml
ansible-playbook -i inventories/dev/hosts.yml playbooks/backup.yml
ansible-playbook -i inventories/dev/hosts.yml playbooks/restore.yml
ansible-playbook -i inventories/dev/hosts.yml playbooks/promote-dr.yml
```

## Backup and Restore Flow

1. `site.yml` installs packages, deploys the sample app, and sets up backup tooling.
2. `backup.yml` runs an on-demand snapshot of app data and config.
3. `restore.yml` restores the latest snapshot to the DR host.
4. `promote-dr.yml` promotes the standby node and serves traffic locally.

## Portfolio Notes

If you publish this project, highlight:

- RPO/RTO target assumptions
- Encryption at rest in S3
- Least-privilege IAM access
- Tested recovery workflow, not only backup creation
- Clear separation between infrastructure and configuration management

## Possible Extensions

- Add Route53 failover or an ALB
- Add PostgreSQL and database-aware backups
- Add CloudWatch alarms and SNS notifications
- Add scheduled restore tests in CI
