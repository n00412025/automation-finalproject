# Validation record

Tested on December 11, 2026, from the Ubuntu automation VM.

| Check | Observed result |
| --- | --- |
| Terraform validation | Passed |
| Initial full apply | 48 added, 0 changed, 0 destroyed |
| Remote state entry count | 48 |
| Terraform-triggered Ansible | All three Linux hosts completed with zero failures and zero unreachable hosts |
| Independent verification playbook | 10 successful tasks per host; zero failures |
| Repeated configuration playbook | Zero changes and zero failures on all three hosts |
| Final Terraform plan | No changes |
| VM1 user100 SSH login | Succeeded using fetched key, BatchMode, and strict known-host checking; no password/passphrase/host-key prompt |
| User groups | user100, user200, user300 belong to cloudadmins and wheel |
| Profile | Required comment and TMOUT=1500 present |
| Data disks | XFS at /xfs and EXT4 at /ext4; UUID-based fstab entries |
| Web pages | Each node serves its public FQDN; index.html mode 0444 |
| Apache | Enabled on boot and serving HTTP |
| Load balancer | Twelve independent HTTP requests returned all three node FQDNs |

These are observed test results, not a guarantee of future availability or a grade.
Reboot survival has not been tested; persistent mounts and service enablement were checked.

## Remaining submission work

- Record the required fresh deployment video. The earlier test was logged, not filmed.
- Capture the full numbered state list and Terraform outputs.
- Record the SSH demonstration and the browser refresh demonstration.
- Assemble the Word document in the required order, including troubleshooting notes.
- Prepare the presentation and share repository access with the instructor.
- Explain the separate backend resource group and Azure naming restrictions.
- Review unprefixed internal resource names and broad lab management-port rules.
- Confirm the database SKU is the cheapest permitted option for the subscription.
- Deallocate idle VMs and destroy workload infrastructure after evaluation, preserving code.

The HTTP test used independent requests; a browser refresh is not guaranteed to
choose a different backend every time. The browser demonstration remains to be recorded.
