# N42 Wallet Facebook data-deletion requests

Public instructions: `https://n42.world/facebook-data-deletion.html`.
Support contact: the existing `team@n42.world` address published in N42's privacy page.
Meta app: `1403945225096358`. This process concerns N42 Wallet, not Club or Mintus.

## Intake and verification

1. Record the user's request and reply in its support thread. An email address, a DID screenshot, or knowledge of a Facebook user ID alone does not prove control.
2. Verify control through the existing authenticated N42 account or an independently verified account-recovery process. Never ask the user to email an access token, password, seed, private key, or recovery code. If control cannot be verified, request suitable non-secret proof and keep the request pending; do not erase another person's association.
3. Identify the exact N42 root identity and its `SOCIAL` binding with subject prefix `n42:v1:facebook:` in the existing ID Hub. The subject encodes the app-scoped Facebook ID; treat it as personal data and do not copy it into public logs or Git. Check the expected app ID in runtime configuration.
4. If this is the only login method, explain the resulting loss of Facebook access before removal. Handle any separate request to close other accounts explicitly. No asset transfer is part of this process.

## Controlled processing

Use the existing privileged identity-service operator access. Before any destructive action, prepare an exact-target read-only preview and obtain the verified account owner's explicit deletion confirmation. Record the private request reference and take a protected, scoped recovery snapshot under the existing retention policy. Do not execute generic cascade deletion against the root identity.

- Serialize against the same exact identity/binding locks used by identity provisioning and binding revocation. Resolve or invalidate pending authorizations for this identity so an earlier flow cannot recreate the removed association.
- Remove the exact N42 Facebook association and any Facebook-derived profile data retained for it. Inspect actual storage first: the N42 Web identity flow currently uses the Facebook ID for the binding and does not automatically initialize the Club avatar path. Do not erase user-authored data or unrelated Google, Apple, Club, Mintus, Matrix or wallet bindings as a shortcut.
- Revoke related N42 sessions and confirm that their access/refresh credentials no longer work. Preserve other service realms and account boundaries.
- Check whether any Facebook-derived data appears in caches, operational exports or backups. Apply the existing access and retention controls, and explain any required retention. Do not claim immediate physical erasure of every backup unless verified.
- Keep blockchain records, wallet assets, private keys and unrelated service records unchanged. Any broader account closure needs its own verified request and review.

## Closeout

Read back the exact binding and session state. Confirm removal/revocation and that unrelated bindings remain intact. Reply in the existing support thread with the outcome, outstanding items, and any retained information and reason. Keep only the request evidence needed under the existing retention rules; do not retain raw provider tokens in a support ticket.

This is a manual verified support workflow. The Meta console must use the **data-deletion instructions URL** option, not an unimplemented automated signed-request callback. No existing user's data is deleted merely by publishing these instructions or submitting App Review. A test request is not evidence that a destructive production request was completed.
