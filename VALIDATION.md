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
Reboot persistence has now been checked; see the follow-up record below.

## Remaining submission work

- Record the required fresh deployment video. The earlier test was logged, not filmed.
- Capture the full numbered state list and Terraform outputs.
- Record the SSH demonstration and the browser refresh demonstration.
- Assemble the Word document in the required order, including troubleshooting notes.
- Prepare the presentation and share repository access with the instructor.
- Explain the separate backend resource group and Azure naming restrictions.
- Review remaining unprefixed internal resource names.
- Confirm the database SKU is the cheapest permitted option for the subscription.
- Deallocate idle VMs and destroy workload infrastructure after evaluation, preserving code.

The HTTP test used independent requests; a browser refresh is not guaranteed to
choose a different backend every time. The browser demonstration remains to be recorded.

## Follow-up security review

Management ports 22, 3389 and 5985 are now restricted to the automation network's
public CIDR using `admin_source_cidr`. Port 80 remains public for the demonstration.
The NSG update completed in place, without replacing infrastructure. NSG rule
names now include the project prefix. Update the CIDR when the public address changes.

The regional PostgreSQL catalogue lists Burstable sizes. This does not establish
subscription eligibility or current pricing; the earlier claim that all Burstable
sizes are blocked has been removed from the variable description. The working
database SKU is unchanged pending that cost check.

`.gitattributes` enforces LF line endings to avoid Windows checkouts changing
Terraform-generated file contents unnecessarily.

## Follow-up reboot tests

- VM1's initial reboot test was interrupted during investigation of a slow
  shutdown. Boot diagnostics showed a metrics-extension stop job. An Azure restart
  was also requested. Once recovery completed, all ten configuration checks passed.
- VM2 and VM3 each completed an unattended reboot and verification, sequentially:
  `ok=11 changed=1 unreachable=0 failed=0`. The one change is the reboot itself.
- XFS/EXT4 mounts and Apache persisted across restarts on all three nodes.
- The verification playbook waits for SSH and permits 600 seconds for reboot.
  No service timeout workaround was installed: the observed warning did not prove
  an indefinite shutdown hang.
- After the management-port restriction, HTTP checks passed and SSH remained
  reachable from the automation VM.
- Final state count remains 48; the follow-up Terraform plan reports no changes.

The initial interrupted test is not presented as a flawless unattended run.
Capture the required fresh deployment and demonstration videos separately.
