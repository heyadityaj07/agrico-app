# Agrico client account deletion

## Applications and entry points

The FlutterFlow application agricou supports both buyer and producer accounts. Both account settings screens open the shared DeleteAccountWidget:

- Buyer: personal information settings.
- Producer: producer personal information settings.

The separate ConfirmationdeleteaccountWidget is for deleting a producer's Stripe Connect account. It is not the Agrico user account deletion flow. The agricoo_admin Flutter app has no user account deletion entry point. The nearby p1-01-baseline tree is a baseline snapshot, not a standalone Flutter app (no pubspec.yaml).

## Client behavior

The shared account dialog explains that deletion is permanent and server cleanup may take time. Confirmation attempts deletion of the currently authenticated Firebase Auth user only. On success, the app clears the local Firebase session and navigates to login. Cancel leaves the account unchanged. Errors keep the user in the app and explain that deletion did not complete.

The client does not delete Firestore documents or Storage objects as part of account deletion. Firebase Auth onUserDeleted owns Stripe-related cleanup, Storage, notifications, chats, orders, producer data, audit data, profile deletion, and durable retries/manual review. Auth deletion success means the server cleanup was initiated, not that all associated data has already been removed.

## Providers and reauthentication

The login screen exposes email/password, Google, and Apple sign-in.

- Email/password: only requests a password after Firebase returns requires-recent-login, then reauthenticates the same Firebase user.
- Google: obtains a Google credential and reauthenticates the same Firebase user on native platforms.
- Apple: obtains a fresh Apple credential and reauthenticates the same Firebase user.
- Google on web and providers without an implemented account sign-in flow: the app gives an actionable sign-out/sign-in instruction and does not retry deletion. The user can then return and request deletion again.

Deletion is retried exactly once after successful reauthentication. A failed or cancelled reauthentication never triggers the retry. Passwords and credentials are not persisted.

## FlutterFlow maintenance

The account_deletion.dart helper and DeleteAccountWidget are hand-maintained FlutterFlow-generated code changes. Preserve or reapply them after regeneration. The client-side helper is shared by both buyer and producer entry points; keep deletion limited to Firebase Auth.
