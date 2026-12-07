# User Accounts and Admin Permissions

In a Microsoft 365 environment, a user account can have different levels of permissions.

It is important to understand that a **user account**, **local administrator**, and **Entra ID administrator** are not always completely separate accounts.

An account can be given additional permissions depending on what the user needs to do.

## User Account

A **user account** is the identity someone uses to sign in.

For example:

```text
sarah@dentallab732.onmicrosoft.com
```

A normal user may use their account to:

* Sign in to their computer
* Use Outlook
* Access Teams
* Access SharePoint
* Use OneDrive
* Access company applications

Most users should only have the permissions they need to perform their job.

---

## Standard User Permissions

A standard user can use the computer normally but has limited permissions to make major system changes.

A standard user can usually:

* Open applications
* Browse the internet
* Access files
* Use Outlook and Teams
* Change basic personal settings

They may not be able to:

* Install certain applications
* Install drivers
* Change important Windows settings
* Make system-wide changes

---

## Local Administrator

A user account can also be given **local administrator rights** on a computer.

This gives the account elevated permissions on that specific Windows device.

A local administrator can usually:

* Install and remove software
* Install drivers
* Change system settings
* Run PowerShell as administrator
* Run Command Prompt as administrator
* Manage local accounts
* Perform advanced troubleshooting

For example:

```text
DL-FRONTDESK-01
```

Sarah could normally be a standard user on this computer.

However, her account could be added to the local **Administrators** group.

This would make Sarah a local administrator on that computer.

This does **not** automatically make Sarah an administrator in Microsoft Entra ID.

---

## Entra ID Administrator

An account can also be assigned an administrative role inside **Microsoft Entra ID**.

These roles control what someone can manage inside the organization's cloud environment.

Depending on the role, an Entra administrator may be able to:

* Create users
* Disable users
* Reset passwords
* Manage groups
* Manage devices
* Configure authentication
* Manage administrative permissions

Some examples of Entra ID roles include:

```text
Global Administrator
User Administrator
Helpdesk Administrator
Groups Administrator
Cloud Device Administrator
```

Different roles have different levels of access.

---

## The Main Difference

The easiest way to understand the difference is:

```text
User Account
     |
     |---- Standard User Permissions
     |
     |---- Local Administrator Rights
     |
     |---- Entra ID Administrator Role
```

The **user account is the identity**.

The permissions assigned to that account determine what the user can do.

For example, one account could be:

```text
Standard user in Windows
Local administrator on one computer
Not an Entra ID administrator
```

Another account could be:

```text
Standard user on their computer
Not a local administrator
Helpdesk Administrator in Entra ID
```

An account could technically have both local administrator rights and an Entra ID administrator role.

---

## Dental Lab Example

Sarah works at the front desk and uses:

```text
sarah@dentallab732.onmicrosoft.com
```

She signs into:

```text
DL-FRONTDESK-01
```

For normal daily work, Sarah only needs standard user permissions.

She can use Outlook, Teams, OneDrive, and other applications without administrator access.

An IT technician may have local administrator permissions on `DL-FRONTDESK-01` so they can install software or troubleshoot the computer.

The technician may also have an Entra ID administrative role that allows them to reset Sarah's password or manage her account.

These are separate permissions.

---

## Best Practice

Users should only receive the permissions they need.

A normal employee usually does not need local administrator or Entra ID administrator access.

Limiting administrator access helps protect computers and company resources from accidental changes or security issues.

This is commonly known as the **principle of least privilege**.
