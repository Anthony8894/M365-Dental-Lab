# Migrate a Local Windows Profile to a Microsoft Entra ID Account

## Scenario

A user signed into Windows with a local account. The goal was to let the user
sign into the same workstation with their Microsoft Entra ID work account and
keep the files and settings from their existing Windows profile. 

## Work account connection, device join, and profile migration

- **Connect a work account.** A user can add their work account under
  **Settings → Accounts → Access work or school** and continue signing into
  Windows with a local account.
- **Join the device to Microsoft Entra ID.** This joins the workstation to the
  organization and allows the user to sign into Windows with their work account.
- **Migrate the Windows profile.** ForensiT User Profile Wizard (ProfWiz)
  configures the existing profile in place so the Entra ID account can use the
  files and settings already stored on the workstation.

## What I did

1. I opened **Settings → Accounts → Access work or school** and saw that the
   user's work account was already listed. Seeing the account there left the
   workstation's original join state unconfirmed.
2. I signed out of the user's Windows session and signed into a support
   administrator account. In that session, **Join this device to Microsoft
   Entra ID** became available. I didn't capture why the option was missing
   in the original session.
3. I started the device join from the administrator session and used the user's
   work account at the Microsoft sign-in prompt. After the join completed, I
   switched users and confirmed that the user could sign into Windows with
   their work account.
4. I ran ProfWiz, selected the user's original local Windows profile, and
   assigned it to their Microsoft Entra ID account.

## Verification

I confirmed that the user could sign into Windows with their Microsoft Entra
ID account after joining the device. To verify the profile migration itself,
sign back in after ProfWiz finishes and open a few files the user recognizes
from their original Desktop, Documents, or Downloads folders.

## What I would check next time

Before changing anything, I would run `dsregcmd /status` from the user's
Windows session and record these two values:

| Field | What to look for |
| --- | --- |
| `AzureAdJoined` under **Device State** | `YES` means the workstation is joined to Microsoft Entra ID. |
| `WorkplaceJoined` under **User State** | `YES` means a work account is registered in the current user's Windows session. |

If `AzureAdJoined` is `NO` and `WorkplaceJoined` is `YES`, the work account
is registered in that session and the workstation has yet to join Entra ID.
If the workstation is already joined to the correct organization, I would
verify the user's Windows sign-in and focus on the profile migration.

For the join prompt, I would have the user enter their own credentials
and complete MFA if prompted.

## References

- [Microsoft Learn — Join an existing Windows device to Microsoft Entra ID](https://learn.microsoft.com/en-us/windows/client-management/mdm-enrollment-of-windows-devices)
- [Microsoft Learn — Interpret dsregcmd output](https://learn.microsoft.com/en-us/entra/identity/devices/troubleshoot-device-dsregcmd)
- [ForensiT — User Profile Wizard](https://www.forensit.com/domain-migration.html)
- [ForensiT — Downloads](https://www.forensit.com/downloads.html)