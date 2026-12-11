# CCGC 5502 Automation Project — 2025

Run from `/home/n00412025/automation/terraform/Project02/project-2025`.
Project01 is the original reference; Project02 uses a separate backend key.
Do not apply both projects: they use the same Azure resource names.

## Prerequisites

Azure CLI login, Terraform, Ansible, and the collections in
`ansible/collections/requirements.yml` must be installed on the automation VM.
The SSH key is `~/.ssh/ccgc5502_rsa`; its public key has the `.pub` suffix.
Subscription ID and Windows/database passwords are read from the existing
`~/.ccgc5502` files. Never commit those files, private keys, state, or plans.

Install collections if needed:

Management ports are restricted to `admin_source_cidr` in `main.tf`. HTTP remains
public. If your network's public IP changes, update this value before applying.

```bash
ansible-galaxy collection install -r ansible/collections/requirements.yml
```

## Validation and deployment

```bash
whoami; hostname; date
terraform init
terraform validate
terraform plan
terraform apply -auto-approve
terraform state list | nl
terraform output
```

Record the entire deployment for the submission. The target workload resource
group must be absent before the recorded fresh deployment. The expected state
count is 48, including generated inventory/configuration and the Ansible runner.
Successful validation or planning alone does not prove a successful deployment.

## Demonstration

The fetched key is `ansible/artifacts/user100_id_ed25519`, mode 0600.
Use VM1's public IP from `terraform output` to match the known-host entry created
by Ansible. Connect as user100 with that key, then record:

```bash
tail -4 /etc/profile
tail -4 /etc/passwd
grep -E 'cloudadmins|wheel' /etc/group
df -Th
```

Open the load-balancer FQDN using HTTP. Record repeated refreshes, seven seconds
apart, and verify all three FQDNs appear. Test each node directly as well.
Repeat the playbook and verify mounts and services survive a reboot.

Run the independent checks from `ansible/`:

```bash
ansible-playbook verify.yml
```

To test reboot persistence, explicitly enable the reboot option. It restarts and
checks one Linux VM at a time:

```bash
ansible-playbook verify.yml -e reboot_test=true
```

## Submission checklist

- Deployment video, including identity, initialization, validation and plan.
- Full 48-line state screenshot and full outputs screenshot.
- user100 passwordless login/configuration video.
- Load balancer browser video showing all three node FQDNs.
- Word document with evidence in the brief's order and troubleshooting notes.
- GitHub repository shared with the instructor; presentation prepared.
- Deallocate idle VMs. Destroy the workload only after evaluation; preserve code.

## Decisions requiring explanation

- Backend storage is deliberately separate so workload destruction preserves state.
- Azure naming restrictions require a leading letter for vault/DNS labels.
- AlmaLinux 9 replaces the original CentOS image for Ansible/monitor compatibility.
- Database SKU cost/availability must be verified for the subscription.
- An HTTP load balancer distributes connections; a different node on every single
  refresh is not a guaranteed round-robin sequence.

No grade or successful deployment is claimed until the live tests and evidence
are complete. Do not submit fabricated screenshots or test results.
