
# Troubleshooting Intune Enrollment

## Overview

- **Date:** December 7, 2026
- **Environment:** Microsoft 365 Dental Lab
- **VM:** DL-FRONTDESK-01
- **OS:** Windows 11 Pro
- **Status:** Resolved

After joining my Windows 11 VM to Microsoft Entra ID, I noticed that the device was not showing up in the Intune admin center.

The purpose of this document is to go over the troubleshooting steps I took, how I resolved the issue, and what I learned throughout the process.

## 1. Verify Entra ID Join

The first thing I wanted to do was confirm that the computer was properly joined to Entra ID.

I ran the following command in PowerShell:

```powershell
dsregcmd /status
```

These were the results:

| Property | Result |
| --- | --- |
| AzureAdJoined | YES |
| DomainJoined | NO |
| DeviceAuthStatus | SUCCESS |
| AzureAdPrt | YES |
| MdmUrl | Populated |

Initially, AzureAdPrt showed NO because I was signed into the local administrator account. When I signed into an Entra ID user account and ran the command again, it showed YES.

At this point, I was able to confirm that the computer was joined to Entra ID and that the user could authenticate properly.

One thing to keep in mind is that joining a computer to Entra ID does not necessarily mean that it is enrolled in Intune.

## 2. Check Licensing and Automatic Enrollment

I went into the Microsoft 365 admin center to verify that both my administrator and user accounts had Microsoft 365 Business Premium assigned with Intune enabled.

I then went into the Intune admin center:

**Devices > Enrollment > Automatic Enrollment**

There are three options under MDM user scope:

- **None:** Automatic enrollment is disabled.
- **Some:** Only users within the selected groups are eligible for automatic enrollment.
- **All:** All users are within the automatic enrollment scope.

Originally, I had the MDM user scope set to Some.

I added the test user to my `SG-Intune-Enrollment` security group. For troubleshooting purposes, I eventually changed the scope to All.

## 3. Check Device Certificates

Another way to check whether a computer has enrolled in Intune is by looking at its certificates.

I opened Certificate Manager using:

```powershell
certlm.msc
```

I navigated to:

**Certificates (Local Computer) > Personal > Certificates**

I noticed that the following certificates were present:

- MS-Organization-Access
- MS-Organization-P2P-Access

However, the Microsoft Intune MDM Device CA certificate was missing.

This gave me a better idea of where the issue was. The computer was joined to Entra ID, but it appeared that Intune enrollment had not completed.

**Screenshot 1: Missing Intune certificate**

## 4. Check Event Viewer

I wanted to see if Windows had recorded any errors regarding MDM enrollment.

I opened Event Viewer and navigated to:

- Applications and Services Logs
  - Microsoft
    - Windows
      - DeviceManagement-Enterprise-Diagnostics-Provider
        - Admin
        - Enrollment

Instead of manually going through each event, I used PowerShell to filter the errors and warnings.

```powershell
Get-WinEvent -LogName "Microsoft-Windows-DeviceManagement-Enterprise-Diagnostics-Provider/Admin" |
Where-Object {$_.Level -eq 2 -or $_.Level -eq 3} |
Select-Object TimeCreated, Id, Message |
Format-List
```

I came across the following event IDs:

| Event ID | Description |
| --- | --- |
| 844 | Windows found a bad enrollment record. |
| 85 | Enrollment Status Page returned a result of 0x0. |

Neither of these events gave me a clear answer as to why the computer was not enrolled in Intune.

## 5. Check Enrollment Records in the Registry

I also checked the registry to see if there were any existing Intune enrollment records.

```powershell
Get-ChildItem "HKLM:\SOFTWARE\Microsoft\Enrollments" |
Get-ItemProperty |
Select-Object PSChildName, ProviderID, EnrollmentState, EnrollmentType, UPN |
Format-Table -AutoSize
```

There were multiple enrollment records, but none of them had `MS DM Server` listed as the ProviderID.

Along with the missing Intune certificate, this was another indication that Intune enrollment had not completed.

I did not make any changes to the registry. The purpose of this command was only to gather information.

## 6. Resolution

After checking the licenses, MDM enrollment scope, certificates, event logs, and registry, I decided to attempt enrollment again.

I first tried connecting using the regular user's credentials, but Windows stated that the computer was already connected to the organization.

I ended up disconnecting the computer from Entra ID and joining it again.

### Steps taken

1. Disconnected the computer from Entra ID.
2. Signed into the local administrator account.
3. Went to Settings > Accounts > Access work or school.
4. Selected Connect.
5. Selected Join this device to Microsoft Entra ID.
6. Entered my Entra administrator credentials.
7. Signed into Windows using my Entra administrator account.
8. Checked the certificates and event logs again.

I kept the MDM user scope set to All during this process.

## 7. Verify Intune Enrollment

After joining the computer again, I ran the following PowerShell command:

```powershell
Get-ChildItem Cert:\LocalMachine\My |
Select-Object Subject, Issuer, NotAfter
```

This time, the Microsoft Intune MDM Device CA certificate was present.

**Screenshot 2: Intune certificate present**

I also checked the tenant status in the Intune admin center:

**Tenant administration > Tenant status**

The following information was displayed:

| Property | Result |
| --- | --- |
| MDM authority | Microsoft Intune |
| Account status | Active |
| Total enrolled devices | 1 |

**Screenshot 3: Intune tenant status**

I then went back to Devices > All devices and was able to find the computer.

| Property | Result |
| --- | --- |
| Device name | DESKTOP-KTMEPUK |
| Managed by | Intune |
| Ownership | Corporate |
| Primary user | Administrator |
| Manufacturer | QEMU |
| Last check-in | December 7, 2026, 10:45 PM |

**Screenshot 4: Successfully enrolled device in Intune**

At this point, I was able to confirm that the computer was enrolled in Intune and communicating with the tenant.

## 8. Possible Root Cause

I believe the issue may have been related to the original MDM enrollment scope.

When I initially joined the computer using my administrator credentials, the administrator may not have been part of the security group assigned to automatic enrollment.

After changing the MDM user scope to All and rejoining the computer, Intune enrollment was successful.

I cannot confirm that this was the exact root cause since multiple troubleshooting steps were performed.

## 9. What I Learned

- Entra ID join and Intune enrollment are two separate processes.
- Having an Intune license does not necessarily mean that a user is within the automatic enrollment scope.
- Certificates can be used to help verify whether a computer is enrolled in Intune.
- Running commands under different user accounts can produce different results.
- PowerShell can be used to gather information instead of manually going through Event Viewer and the registry.
- A computer can successfully enroll in Intune and still have issues with compliance or configuration policies.

## 10. Next Steps

Since I have limited resources on my Proxmox machine, my plan is to have one shared VM for each department rather than one VM for each employee.

Each employee will sign into their department's computer using their own Entra ID credentials.

- [ ] Rename the computer to DL-FRONTDESK-01.
- [ ] Remove the primary user in Intune.
- [ ] Create a device security group.
- [ ] Test signing in with multiple front-desk users.
- [ ] Experiment with Shared PC configuration policies.
- [ ] Test compliance and configuration policies.
- [ ] Investigate the BitLocker and TPM errors found in Event Viewer.
- [ ] Verify the Intune license count.
- [ ] Change the MDM enrollment scope back to Some.
