# Dental Lab VMs

## DL-FRONTDESK-01

This is the Windows 11 Pro VM I’m setting up on `pve-main` to act
as the front-desk computer. I’ll use it to practice joining a PC
to Entra ID, enrolling it in Intune, testing policies, and
troubleshooting Outlook profiles.

My plan is to give it 4 vCPUs, 8 GB of RAM, and an 80 GB disk.
I’ll turn it on when I need to test something on the computer
itself. If I’m just creating users, managing groups, or checking
mailbox permissions, I can do that in the browser with the VM off.

## DL-BILLING-01

I might add a second Windows 11 VM later. For example, if I want
to see whether an Intune policy reaches the front-desk PC and
leaves the billing PC alone, I can use both VMs to test that.

## Windows Server 2025

I’m using this VM for my separate Active Directory lab. It can
stay off while I’m working on the Dental Lab. That goes for the two other windows vm's. 