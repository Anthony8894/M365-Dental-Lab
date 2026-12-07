# Joining DL-FRONTDESK-01 to Microsoft Entra ID

## Overview

My plan is to give each department one shared Windows computer. Each department has multiple employees, so sharing a Proxmox VM lets me simulate how they would use a department computer without building a separate VM for everyone.

- Billing
- Clinical
- Front Desk
- Administration
- IT

The Dental Lab admin account belongs to IT. I’m starting with `DL-FRONTDESK-01`. Once the device is enrolled in Intune, I’ll test how much of the app setup I can do centrally and document how each department gets the apps it needs.

## Step 1. Check whether the computer is already joined

I opened PowerShell and ran:

```powershell
dsregcmd /status
```

Under **Device State**, I checked `AzureAdJoined`. `YES` means the computer is Entra joined. `NO` means it isn’t. I like using PowerShell for this because it’s easy to confuse a work account connected in Windows with a computer that’s actually joined to Entra.

**Screenshot 1**

## Step 2. Join the computer to the Dental Lab tenant

I went to **Settings → Accounts → Access work or school** and clicked **Connect** next to **Add a work or school account**.

**Screenshot 2**

Under **Alternate actions**, I selected **Join this device to Microsoft Entra ID**. I signed in with my Dental Lab admin account and confirmed I was joining the correct organization.

**Screenshot 3**

For the Intune part of the lab, I also check that the account doing the enrollment has Intune enabled through a license such as Microsoft 365 Business Premium. For automatic enrollment during the join, that account also needs to be in the tenant’s MDM user scope.

## Step 3. Test signing in with a Dental Lab account

After the join, I opened **Start**, clicked my profile icon, and switched away from the local Windows account. On the sign-in screen, the option to enter a different account may appear as **Other user**.

**Screenshot 4**

I signed in with my Dental Lab admin account to confirm it worked. After that, I switched to Amelie’s account to test the computer from a front-desk employee’s perspective.

**Screenshot 5**

Other users in the same tenant can sign in with their own work accounts if the device’s sign-in policies allow it. Each user gets their own Windows profile on the shared computer.

**Screenshot 6**

## Result

`DL-FRONTDESK-01` is joined to the Dental Lab’s Entra tenant. Intune enrollment is still pending. In the next document, I’ll cover how I enroll the VM and verify that it checks in to Intune.