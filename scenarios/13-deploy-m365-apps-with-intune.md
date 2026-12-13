# Deploying Microsoft 365 Apps with Intune

**Lab date:** December 10, 2026


![0](../screenshots/deploy-apps/01-da.png)

![0](../screenshots/offboarding/user-offboarding-00.png)


## Overview

I used Intune’s built-in Microsoft 365 Apps deployment to install Office on a shared Front Desk workstation in the Dental Lab. Intune reported the installation as **Installed** after about 20 minutes.

## 1. Confirm the device is ready

Before creating the deployment, I verified that the Front Desk device was enrolled in Intune. The device was Microsoft Entra joined, and it was already a member of the `dl-frontdesk` security group.

![0](../screenshots/deploy-apps/01-da.png)

## 2. Create the app deployment

In the Intune admin center, I went to **Apps → All apps → Create**. I selected the Windows platform and chose **Microsoft 365 Apps for Windows 10 and later**.

![1](../screenshots/deploy-apps/02-da.png)

On the **App information** page, I changed the display name and kept the prefilled description. Fields marked with an asterisk are required.

![2](../screenshots/deploy-apps/03-da.png)

## 3. Configure the app suite

I deselected **Publisher** because the lab didn’t need it and Microsoft was retiring it. I kept most of the default settings and selected **Remove MSI** to remove any older MSI-based Office installations.

I chose **Current Channel** for Office feature updates and set **Use shared computer activation** to **Yes**. The Front Desk workstation is shared, so Office is installed once on the device and each employee activates it with their own eligible Microsoft 365 license.

![3](../screenshots/deploy-apps/04-da.png)

## 4. Assign and review the deployment

On the **Assignments** page, I chose who would receive the app suite. Most users in the lab have Microsoft 365 Business Premium, so a broader rollout could make sense after validating the deployment on the Front Desk workstation. I reviewed the configuration and assignment before creating the deployment.

![5](../screenshots/deploy-apps/05-da.png)

## 5. Verify the result

I kept the Front Desk workstation powered on and connected to the internet while Intune processed the deployment. After about **20 minutes**, the device’s install status showed **Installed**.

![6](../screenshots/deploy-apps/06-da.png)

## Conclusion

The Intune report confirmed that Microsoft 365 Apps installed on the Front Desk workstation. The remaining check is to sign in as a licensed Front Desk user, open Word, and confirm that Office activates in that user’s profile.

## References

- [Microsoft Learn — Add Microsoft 365 Apps to Windows devices using Intune](https://learn.microsoft.com/en-us/intune/app-management/deployment/add-microsoft-365-windows)
- [Microsoft Learn — Shared computer activation](https://learn.microsoft.com/en-us/microsoft-365-apps/licensing-activation/overview-shared-computer-activation)
- [Microsoft Support — Publisher retirement](https://support.microsoft.com/en-us/publisher/microsoft-publisher-will-no-longer-be-supported-after-october-2026)