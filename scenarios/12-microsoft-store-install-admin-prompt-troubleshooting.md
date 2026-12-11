# Microsoft Store install prompted for administrator credentials

## Scenario

A user started installing an application from Microsoft Store and Windows asked for administrator credentials. The installation completed after IT supplied the workstation’s built-in local `Administrator` credentials. The specific app is called pdf xchange and can be found on ms store.

## Screenshot 1 — Preparing the local Administrator account

![1](../screenshots/scenarios-screenshots/msstore-install-admin-prompt-troubleshooting/msstore1.png)

| Command shown | What it did |
| --- | --- |
| `net user Administrator [redacted]` | Set a password for the existing local `Administrator` account. |
| `net user Administrator /active:yes` | Ensured that the local `Administrator` account was enabled. The success message doesn't tell us whether the account was already enabled. |

Both commands succeeded from a PowerShell session that already had sufficient privileges. The commands prepared a local account whose credentials IT could supply at the Windows prompt. If the prompt asks for a username, `.\Administrator` explicitly points Windows to the local account on that workstation.

## Screenshot 2 — Checking the local Administrators group

![2](../screenshots/scenarios-screenshots/msstore-install-admin-prompt-troubleshooting/msstore2.png)

`net localgroup administrators` lists the members of the workstation’s local **Administrators** group. The screenshot shows the local `Administrator` account and two entries prefixed with `AzureAD\`, the Windows prefix for the Microsoft Entra accounts shown. The output establishes local group membership. Whether the local account is enabled, which tenant roles the Entra accounts hold, and how they got local admin rights are separate questions.

The next line only shows the start of a `dsreg...` command. To check the device’s join state, run `dsregcmd /status` and read **Device State**. `AzureAdJoined : YES` with `DomainJoined : NO` indicates a Microsoft Entra joined device. If both say `YES`, the device is Microsoft Entra hybrid joined.

## Conclusion

I reset the password for the built-in local `Administrator` account and made sure the account was enabled. I then used its credentials to approve the Windows prompt, and the PDF-XChange installation completed successfully.

## References

- [Microsoft Learn — User Account Control settings](https://learn.microsoft.com/en-us/windows/security/application-security/application-control/user-account-control/settings-and-configuration/)
- [Microsoft Learn — net user](https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/net-user)
- [Microsoft Learn — Local administrators on Microsoft Entra joined devices](https://learn.microsoft.com/en-us/entra/identity/devices/assign-local-admin)
- [Microsoft Learn — Troubleshoot devices with dsregcmd](https://learn.microsoft.com/en-us/entra/identity/devices/troubleshoot-device-dsregcmd)
