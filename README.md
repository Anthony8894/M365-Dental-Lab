# M365 Dental Lab

I built this cloud-only Microsoft 365 lab to practice the kind of administration and troubleshooting I do at an MSP. It simulates a small dental office with Front Office, Billing, Clinical, Administration, and IT staff, with Microsoft 365 Business Premium assigned to selected test users.

The lab covers user onboarding and offboarding, mailbox and group administration, MFA recovery, and Windows endpoint management. My goal is to document what I changed, how I verified it, and what I’d check if it failed.

## Start here

| Scenario | What I worked on |
| --- | --- |
| [Troubleshooting Intune enrollment](scenarios/11-intune-enrollment-troubleshooting.md) | Investigated why an Entra-joined Windows VM was missing from Intune. Checked licensing, certificates, event logs, and enrollment records, then verified enrollment after rejoining the device. |
| [MFA recovery after a phone replacement](scenarios/14-mfa-recovery-after-phone-replacement.md) | Documented an anonymized support call where MFA setup stalled on a replacement iPhone. The case explains how a temporary Entra credential helped the user register Authenticator and a passkey. |
| [Deploying Microsoft 365 Apps with Intune](scenarios/13-deploy-m365-apps-with-intune.md) | Deployed Office to the Front Desk VM, configured shared computer activation, and confirmed Intune reported **Installed**. Activation under the licensed user profile is a follow-up check. |

## Lab architecture

![M365 Dental Lab architecture](Diagrams/m365-dental-lab-architecture.png)

| Area | What the lab covers |
| --- | --- |
| Microsoft 365 admin center | Test users, license assignments, onboarding, and offboarding |
| Microsoft Entra ID | Cloud identities, groups, MFA recovery, and sign-in troubleshooting |
| Exchange Online | Shared mailboxes, distribution lists, and mailbox permissions |
| Teams, OneDrive, and SharePoint | Collaboration and file access, with a private SharePoint access pilot planned |
| Microsoft Intune and Proxmox | `DL-FRONTDESK-01` is a Windows 11 Pro VM on Proxmox that is Entra joined and enrolled in Intune. Billing and Clinical workstations are planned. |

## Repository guide

| Folder | What’s inside |
| --- | --- |
| [`scenarios/`](scenarios/) | Troubleshooting cases and hands-on lab walkthroughs |
| [`docs/`](docs/) | Operational notes and repeatable procedures |
| [`admin centers/`](admin%20centers/) | Guides organized by Microsoft 365 admin center |
| [`applications/`](applications/) | Application support and troubleshooting notes |
| [`powershell/`](powershell/) | PowerShell examples for administration and troubleshooting |
| [`screenshots/`](screenshots/) | Supporting images for the walkthroughs |

## Next lab work

- Verify Office activation as the licensed Front Desk user.
- Deploy a Win32 app and troubleshoot its detection rule.
- Test a private SharePoint site with Front Desk and Billing users, then verify that access is removed when group membership changes.