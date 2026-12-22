# Facebook production review preparation — 2026-11-16

N42 Wallet uses Meta app `1403945225096358`. Its review draft is
`1403945291763018`. This is independent of 11X Club and Mintus.

## Saved configuration and company facts

- The verified business remains Si46world digital technology inc. The responsible
  legal entity is `SI46WORLD DIGITAL TECHNOLOGY INC`, Canada.
- Data deletion instructions are now saved in Meta as
  `https://n42.world/facebook-data-deletion.html`. The page is public, returns 200
  and provides the existing `team@n42.world` contact and account-control checks.
  This is a manual request process; no automated deletion callback is claimed.
- The page source is `n42-world/public/facebook-data-deletion.html`. The website
  build and SEO/prerender checks passed. Only this new static file was installed
  in `/var/www/html/N42/chain/dist/`; no service or unrelated site was replaced.
  Public bytes matched SHA-256
  `7143edf4be454e347f2a9529d98d56cbeafd2d85d669239f045944afc4cfc068`.
- Meta publication settings now pass their required-field check. The owner
  explicitly approved this review's terms, submission and publication.
- Data processors were prefilled from 11X and reviewed: company itself (US),
  Hetzner Online GmbH (US/Germany), Hetzner US LLC (US), IT/cloud storage and
  processing. N42 identity PostgreSQL/Redis are on the existing Hetzner host;
  metadata reports `us-east`, `ash-dc1`.
- The form records no national-security disclosures in the preceding 12 months.
  The owner explicitly confirmed all four government-request safeguards on
  2026-11-16: legality review, challenging unlawful requests, data minimization and
  recording requests/replies. These replace the stale prefilled “none” answer.

## Reviewer access and review packages

Saved separate instructions for Web, iOS and Android, including exact entry
points, `public_profile` only, repeated-login continuity, no payment requirement
and separation of Chat identity from wallet transaction signing.

- Web identity page: `https://n42.world/v1/auth/n42/browser/login`.
- Callback: `https://n42.world/v1/auth/n42/social/facebook/callback`.
- iOS/Android app identifier: `ai.n42.www`.
- Review build: `2.5.4 (73552)`, source `54bb0e58a`.
- iOS Simulator Debug build passed with `N42_NATIVE_AUTH_URL=https://n42.world`
  and `N42_CHAT_FACEBOOK_IOS_ENABLED=true`. The app has the dedicated Facebook ID
  and both arm64/x86_64 Simulator executable architectures.
- Android arm64 Debug build passed with `N42_NATIVE_AUTH_URL=https://n42.world`.
  APK metadata is `ai.n42.www`, version `2.5.4 (73552)`, target SDK 36. Signature
  verification passed. Existing future Kotlin and Windows plugin warnings did not
  fail the build.
- Existing Podfile.lock was preserved; build-time checksum-only changes were
  reverted. No dependency upgrade or source feature gate was committed.

Packages are outside Git at
`~/.local/share/n42/facebook-review-2026-11-16/`:

| Package | SHA-256 |
| --- | --- |
| `n42-facebook-review-ios-73552.zip` | `d235bac3eff997e79c0a323791ce931f7b98ed9f86098202b0fc46367364f162` |
| `n42-facebook-review-android-73552.apk` | `a58bb02c4d60c4daf8868c474f2ae075b806114a024f7d433f04d0c3b097d5f8` |

Meta upload attempts initially failed with `rupload.facebook.com` /
`ERR_CONNECTION_CLOSED`. After connection recovery, both packages uploaded and
were saved in their respective platform sections. Web, iOS and Android each show
complete; all five review steps show 100%, and Submit for Review is enabled.
No global proxy setting was changed.

## Submitted result

After the owner's explicit acceptance, the final Meta Platform Terms / Developer
Policies checkbox was selected and the submission was sent. The application
review page now shows **In Review**, new request `public_profile`, submission
`1403945291763018`.

The publication page was checked after submission. It now requires **Complete
App Review** and disables Publish. The app remains unpublished until Meta allows
publication; no ordinary non-role availability or approval is claimed. Use the
existing submission to follow the decision rather than creating a duplicate.

## Acceptance boundaries

Earlier two-login Web checks used a developer/test Facebook account. Building or
uploading review packages does not establish native Limited Login, Android
handoff, Matrix account reuse, wallet signing, App Store/TestFlight acceptance or
ordinary non-role account acceptance. No device install, funded-wallet action,
TestFlight upload, native Google activation or new production backend deployment
was performed in this task. Follow-up native QA remains open.
