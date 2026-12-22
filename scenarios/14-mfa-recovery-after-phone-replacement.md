# Microsoft 365 MFA recovery after an iPhone replacement

A Microsoft 365 user could enter her password after replacing her iPhone, but she couldn’t complete the verification offered at sign-in. A temporary Entra credential let her finish registering Microsoft Authenticator and an Apple Passwords passkey.

**Environment** — Microsoft 365 and Microsoft Entra ID. The support case is anonymized. The cloud-only Dental Lab exercise is planned.

## What happened

1. After entering her Microsoft 365 email and password, the user expected a phone call or text. The sign-in screen showed two Microsoft Authenticator options instead. She had a new iPhone and hadn’t installed Authenticator on it yet.
2. In Entra, I selected **Require re-register MFA**. During setup on the new iPhone, the user kept returning to a sign-in prompt before reaching the QR code registration step.
3. I issued a temporary credential in Entra. The user got through enrollment, set up Authenticator, and registered a new passkey using Apple Passwords / iCloud Keychain.

The code and recovery flow are consistent with a **Temporary Access Pass (TAP)**. The ticket or Entra audit records would confirm the credential type. An Authenticator registration associated with the old phone could explain why the user couldn’t approve a prompt. The reason phone and text were missing and the cause of the setup loop remain unconfirmed.

## What I would check first next time

- **Confirm the user’s identity** using the help desk’s established process before changing authentication methods or issuing a TAP.
- In **Entra ID → Users → [user] → Authentication methods**, check what is registered and ask which methods the user can still access. A work or school account name can reappear after restoring Authenticator, while the registration still needs to be completed on the new phone. [Microsoft Support — Restore Authenticator credentials](https://support.microsoft.com/en-us/authenticator/restore-account-credentials-from-microsoft-authenticator)
- Check the failed sign-in’s **Authentication Details** and **Conditional Access** tabs. Compare the methods attempted with the methods allowed for that user. The options shown at sign-in are one piece of evidence. [Microsoft Learn — Sign-in log details](https://learn.microsoft.com/en-us/entra/identity/monitoring-health/concept-sign-in-log-activity-details)
- Confirm a recovery path before selecting **Require re-register MFA**. It removes registered phone numbers, Authenticator app registrations, and software OATH tokens, and deactivates hardware OATH tokens. [Microsoft Learn — Manage authentication methods](https://learn.microsoft.com/en-us/entra/identity/authentication/howto-mfa-userdevicesettings)

![Require re-register MFA on the test user's Authentication methods page](../screenshots/scenarios-screenshots/mfa-new-phone/re-register-mfa.png)

## How a Temporary Access Pass helps

A TAP is a short-lived sign-in credential that an authorized administrator can issue if the user is in scope for the tenant’s TAP policy. It lets the user sign in to **Security info** and enroll new methods when the registered methods are unavailable. It is independent of the user’s password. In this case the temporary credential let the user continue. That outcome leaves the cause of the earlier loop open. [Microsoft Learn — Temporary Access Pass](https://learn.microsoft.com/en-us/entra/identity/authentication/howto-authentication-temporary-access-pass)

## Where the passkey is saved

A passkey uses a key pair. Microsoft Entra registers the public key for the work account. The passkey provider holds the private key, and Face ID or the device PIN can authorize its use. A passkey is phishing-resistant because it is bound to the legitimate sign-in site. [Microsoft Learn — Passkeys in Entra](https://learn.microsoft.com/en-us/entra/identity/authentication/concept-fido2)

| Where the passkey is saved | What happens when the phone is replaced |
| --- | --- |
| **Apple Passwords / iCloud Keychain** | The passkey is available on the iPhone where it was created. With iCloud Keychain enabled, it syncs end-to-end encrypted to eligible Apple devices using the same Apple Account. It can become available on a future replacement iPhone once Keychain sync is restored. Entra policy must allow the synced passkey. |
| **Microsoft Authenticator passkey** | The passkey is bound to the phone where it was registered. Use another available sign-in method or help desk recovery to register a new passkey on the replacement. |

Both providers can hold a passkey for the same Microsoft 365 account, subject to tenant policy. **Authenticator push approval** is a separate registration that can require setup again after a phone transfer, even when an iCloud passkey syncs successfully. [Microsoft Learn — Synced passkeys](https://learn.microsoft.com/en-us/entra/identity/authentication/how-to-synced-passkeys) · [Apple Support — Passkey security](https://support.apple.com/en-us/102195)

## Cloud-only Dental Lab exercise

1. Use a disposable non-admin test account. Keep a separate lab admin session open, and confirm that the test account is in scope for Authenticator, TAP, and the passkey type you plan to test.
2. Register Authenticator and verify it works. Start a fresh sign-in while treating the original Authenticator device as unavailable. Record the options shown and check the corresponding Entra sign-in log.
3. In the test user’s **Authentication methods**, add a short-lived TAP. Use it to open [Security info](https://mysignins.microsoft.com/security-info) in a private browser session. Register Authenticator on the iPhone. If using QR enrollment, display the QR code on the computer and scan it from the phone.
4. Add a passkey with a provider allowed by the lab tenant. For Apple Passwords, confirm the entry appears in the iPhone’s Passwords app after registration.
5. In a fresh browser session, test Authenticator and the passkey independently as the test user. Check the Entra sign-in details to confirm which method was used. Remove obsolete test registrations and delete any TAP still active.

### Lab verification

| Check | Record after testing |
| --- | --- |
| Sign-in with original Authenticator unavailable | Offered methods and what Entra logged |
| TAP sign-in | Whether the test user reached Security info and completed enrollment |
| Authenticator on the replacement phone | Result of a fresh approval test |
| Passkey | Provider selected and result of a fresh passkey sign-in |
| Optional iCloud sync test | Whether the passkey appeared and worked on a second eligible Apple device |

Use sanitized lab screenshots. Keep email addresses, tenant identifiers, enrollment QR codes, and access passes out of the repo.