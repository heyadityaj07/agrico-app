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

### Actual delete-dialog sequence

1. The delete dialog's "Yes, Delete" action first calls
   `reauthenticateForAccountDeletion(context, password)`.
2. If that returns `false`, the dialog shows an identity-verification error and
   returns without calling `authManager.deleteUser`.
3. If it returns `true`, the dialog calls `authManager.deleteUser`.
4. `authManager.deleteUser` delegates to `deleteCurrentAccount`.
5. `deleteCurrentAccount` calls `runAccountDeletion` in
   `account_deletion.dart`, passing `delete: user.delete` and an internal
   reauthentication callback.
6. `runAccountDeletion` attempts `user.delete()` first. If deletion throws
   `requires-recent-login`, it invokes its internal reauthentication callback
   and retries deletion exactly once.
7. Success returns `true` to the dialog, which shows the server-cleanup message
   and navigates to login. Failure returns `false` and keeps the user in the
   app.

The dialog always performs the explicit pre-reauthentication in step 1. The
delete-first/reauth-retry sequence in `runAccountDeletion` is a defensive
fallback: because step 1 normally satisfies Firebase's recent-login
requirement, the fallback is not normally reached. It only occurs if Firebase
still reports `requires-recent-login` or the session changes between the two
steps. The dialog itself never calls `user.delete()` directly and does not call
`account_deletion.dart` directly.

### Provider behavior

- Email/password: the dialog shows a password field for accounts with a
  password provider and reauthenticates the same Firebase user with an email
  credential. The helper fallback also requests a password.
- Google: the dialog uses Firebase's provider reauthentication
  (`reauthenticateWithProvider(GoogleAuthProvider())`). The helper fallback
  obtains a Google credential and reauthenticates the same user. Google web
  fallback is unsupported and returns an actionable sign-out/sign-in error.
- Apple: both the dialog action and the helper fallback use the same nonce
  flow: a SHA-256 nonce is sent to Apple, and the raw nonce plus Apple identity
  token are sent to Firebase via `OAuthProvider('apple.com')`. They do not use
  Firebase's Apple provider flow.
- Providers without an implemented account sign-in flow: the app returns an
  actionable error and does not retry deletion.

A failed or cancelled reauthentication never triggers deletion. Passwords and
credentials are not persisted.

Success means the Firebase Auth identity was deleted. The dialog text explains
that server-side cleanup may continue afterward; the client does not claim that
all associated Firestore, Storage, or Stripe cleanup has finished.

## FlutterFlow maintenance

The account_deletion.dart helper and DeleteAccountWidget are hand-maintained FlutterFlow-generated code changes. Preserve or reapply them after regeneration. The client-side helper is shared by both buyer and producer entry points; keep deletion limited to Firebase Auth.
