import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';

import 'apple_auth.dart' as apple_auth;

/// Deletes only the Firebase Auth identity. Server-side data cleanup is owned
/// by the onUserDeleted backend trigger.
Future<String?> deleteCurrentAccount(BuildContext context) async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return 'Your session has ended. Please sign in again.';

  return runAccountDeletion(
    delete: user.delete,
    reauthenticate: () async {
      final credential = await _credentialForUser(context, user);
      if (credential == null) throw const AccountDeletionCancelled();
      await user.reauthenticateWithCredential(credential);
    },
  );
}

/// Runs the deletion/recent-login retry sequence. Kept injectable so the
/// security-sensitive ordering can be tested without live Firebase services.
Future<String?> runAccountDeletion({
  required Future<void> Function() delete,
  required Future<void> Function() reauthenticate,
}) async {
  try {
    await delete();
    return null;
  } catch (error) {
    if (error is! FirebaseAuthException ||
        error.code != 'requires-recent-login') {
      return _deletionError(error);
    }
  }

  try {
    await reauthenticate();
  } catch (error) {
    return _deletionError(error);
  }

  try {
    await delete();
    return null;
  } catch (error) {
    return _deletionError(error);
  }
}

class AccountDeletionCancelled implements Exception {
  const AccountDeletionCancelled();
}

Future<AuthCredential?> _credentialForUser(
  BuildContext context,
  User user,
) async {
  final providerIds = user.providerData.map((info) => info.providerId).toSet();

  if (providerIds.contains(EmailAuthProvider.PROVIDER_ID)) {
    final password = await _requestPassword(context);
    if (password == null) return null;
    final email = user.email;
    if (email == null || email.isEmpty) {
      throw FirebaseAuthException(
        code: 'invalid-user',
        message: 'This account has no email address for password verification.',
      );
    }
    return EmailAuthProvider.credential(email: email, password: password);
  }

  if (providerIds.contains(GoogleAuthProvider.PROVIDER_ID)) {
    if (kIsWeb) {
      throw UnsupportedError(
        'Please sign out, sign back in with Google, then retry account deletion.',
      );
    }
    final account =
        await GoogleSignIn(scopes: const ['profile', 'email']).signIn();
    if (account == null) return null;
    final auth = await account.authentication;
    final idToken = auth.idToken;
    if (idToken == null) {
      throw FirebaseAuthException(
        code: 'missing-google-token',
        message: 'Google did not return an identity token.',
      );
    }
    return GoogleAuthProvider.credential(
      idToken: idToken,
      accessToken: auth.accessToken,
    );
  }

  if (providerIds.contains('apple.com')) {
    final rawNonce = apple_auth.generateNonce();
    final nonce = apple_auth.sha256ofString(rawNonce);
    final apple = await SignInWithApple.getAppleIDCredential(
      scopes: const [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: nonce,
    );
    final token = apple.identityToken;
    if (token == null) {
      throw FirebaseAuthException(
        code: 'missing-apple-token',
        message: 'Apple did not return an identity token.',
      );
    }
    return buildAppleReauthenticationCredential(
      identityToken: token,
      rawNonce: rawNonce,
    );
  }

  throw UnsupportedError(
    'Please sign out, sign back in with your account provider, then retry account deletion.',
  );
}

/// Builds the Firebase credential from Apple's ID token and the raw nonce
/// that was hashed for the Sign in with Apple request.
AuthCredential buildAppleReauthenticationCredential({
  required String identityToken,
  required String rawNonce,
}) {
  return OAuthProvider('apple.com').credential(
    idToken: identityToken,
    rawNonce: rawNonce,
  );
}

Future<String?> _requestPassword(BuildContext context) async {
  final controller = TextEditingController();
  try {
    return await showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Confirm your password'),
        content: TextField(
          controller: controller,
          autofocus: true,
          obscureText: true,
          decoration: const InputDecoration(labelText: 'Password'),
          onSubmitted: (_) => Navigator.of(dialogContext).pop(controller.text),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: const Text('Continue'),
          ),
        ],
      ),
    );
  } finally {
    controller.dispose();
  }
}

String _deletionError(Object error) {
  if (error is AccountDeletionCancelled) {
    return 'Reauthentication was cancelled. Your account was not deleted.';
  }
  if (error is UnsupportedError) {
    return error.message ??
        'Please sign in again, then retry account deletion.';
  }
  if (error is FirebaseAuthException) {
    if (error.code == 'wrong-password' ||
        error.code == 'invalid-credential' ||
        error.code == 'user-mismatch') {
      return 'Identity verification failed. Your account was not deleted.';
    }
    if (error.code == 'requires-recent-login') {
      return 'Please sign out, sign back in with your account provider, then retry account deletion.';
    }
    return 'Account deletion failed (${error.code}). Your account was not deleted. Please try again.';
  }
  return 'Account deletion failed. Your account was not deleted. Please try again.';
}
