# N42Chat Matrix 1.20 upgrade and client adaptation

Date: 2026-12-22

## Current evidence

- The host app pins `n42_chat` to commit `191ef2c974e8a1f493fa9c27688c28332ce7cc0a`.
- That package declares Matrix Dart SDK `^16.0.1`, `flutter_vodozemac ^0.9.0`, and `livekit_client ^2.6.0`. The host lock resolves Matrix `16.0.4`, vodozemac `0.9.1`, and LiveKit `2.13.2`.
- The inspected media helper uses Matrix authenticated media endpoints and sends a same-origin `Authorization` header. It does not place `access_token` in a URL. A host regression test now protects this behavior.
- The public homeserver `https://m.si46.world` currently advertises protocol versions through `v1.19`. Its client discovery publishes the homeserver, TURN and LiveKit focus. It does not provide public evidence of Matrix `v1.20` support.
- SSH access to `5.161.249.184` works, but that host currently has no visible Matrix container or deployment compose directory. It is not a safe production upgrade target without the real deployment entry point.

The report's Matrix 1.20 features are therefore treated as a compatibility target. They are not treated as deployed in production.

## Ten-stage delivery plan

1. **Identify the deployment owner.** Record the actual host, compose or Kubernetes entry point, image tag or digest, mounted config, database volume and media volume. Stop if any item is missing.
2. **Capture a recovery point.** Back up the database, media, signing keys and configuration separately. Record SHA-256 values and test extraction on an isolated host.
3. **Pin the candidate server.** Select a released Tuwunel or Synapse build that explicitly supports the required Matrix 1.20 endpoints. Do not use `latest`. Save the image digest and release notes.
4. **Rehearse startup.** Start the candidate against a copy of the recovery data with federation, push and public registration disabled. Require clean startup and shutdown with no migration error.
5. **Build the compatibility matrix.** Test old and new server combinations for password and token login, soft logout, sync, room creation, membership changes, media, push, federation discovery and LiveKit discovery.
6. **Verify encrypted recovery.** Test cross-signing, key backup, a new device, removed-device access, offline recovery and encrypted media. A server version check alone cannot pass this stage.
7. **Adapt client media and auth.** Keep media tokens in `Authorization` headers on the homeserver origin. Reject cross-origin header attachment. Keep access tokens out of URLs, logs, deep links and analytics. The new host tests cover the first two rules.
8. **Adapt MatrixRTC and sync conditionally.** Keep the current LiveKit path until MatrixRTC transport support is proven by the selected server, Dart SDK and LiveKit versions. Do not claim Sliding Sync or MatrixRTC 1.20 support from an unstable feature flag.
9. **Controlled production cutover.** Stop writes only for the approved window, preserve a pre-cutover snapshot, deploy the pinned digest, run readiness checks, then run authenticated client, E2EE, media, push and call probes.
10. **Observe and close.** Monitor sync latency, 4xx/5xx, media failures, device verification failures, push delivery and call setup for 24 hours. Keep the old image and rollback snapshot. Publish a release note that separates automated, live-service and device evidence.

## Acceptance gates

- No access token appears in a media URL, deep link, log or analytics payload.
- No duplicate or lost message in the cross-device recovery suite.
- A removed device cannot decrypt a new protected session.
- Media download and thumbnail requests use same-origin authorization and reject an unrelated origin.
- Login, soft logout, key backup restore, media, push and LiveKit call probes pass against the deployed server.
- The server advertises the intended protocol version before the client release is promoted.
- A tested rollback preserves a recoverable snapshot and does not run an old binary against migrated data.

## Not completed in this change

The production server was not upgraded. The deployment project and current Matrix host were not located from the supplied SSH target, so changing a server or publishing a client build would be unsafe. Matrix 1.20 support, real-account E2EE recovery, push delivery and two-device calls remain live acceptance work.
