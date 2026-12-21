import 'package:agricou/auth/firebase_auth/account_deletion.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Apple reauthentication credential uses only the ID token and raw nonce',
      () {
    const idToken = 'apple-identity-token';
    const rawNonce = 'generated-raw-nonce';

    final credential = buildAppleReauthenticationCredential(
      identityToken: idToken,
      rawNonce: rawNonce,
    );

    expect(credential.providerId, 'apple.com');
    expect(credential.asMap()['idToken'], idToken);
    expect(credential.asMap()['rawNonce'], rawNonce);
    expect(credential.accessToken, isNull);
  });

  group('runAccountDeletion', () {
    test('does not reauthenticate after direct deletion succeeds', () async {
      var deleteCalls = 0;
      var reauthenticationCalls = 0;

      final error = await runAccountDeletion(
        delete: () async => deleteCalls++,
        reauthenticate: () async => reauthenticationCalls++,
      );

      expect(error, isNull);
      expect(deleteCalls, 1);
      expect(reauthenticationCalls, 0);
    });

    test('reauthenticates before retrying a recent-login failure', () async {
      var deleteCalls = 0;
      var reauthenticated = false;

      final error = await runAccountDeletion(
        delete: () async {
          deleteCalls++;
          if (deleteCalls == 1) {
            throw FirebaseAuthException(code: 'requires-recent-login');
          }
          expect(reauthenticated, isTrue);
        },
        reauthenticate: () async => reauthenticated = true,
      );

      expect(error, isNull);
      expect(deleteCalls, 2);
      expect(reauthenticated, isTrue);
    });

    test('does not retry deletion when reauthentication fails', () async {
      var deleteCalls = 0;

      final error = await runAccountDeletion(
        delete: () async {
          deleteCalls++;
          throw FirebaseAuthException(code: 'requires-recent-login');
        },
        reauthenticate: () async {
          throw FirebaseAuthException(code: 'wrong-password');
        },
      );

      expect(error, contains('Identity verification failed'));
      expect(error, contains('not deleted'));
      expect(deleteCalls, 1);
    });

    test('does not reauthenticate or retry after a network error', () async {
      var deleteCalls = 0;
      var reauthenticationCalls = 0;

      final error = await runAccountDeletion(
        delete: () async {
          deleteCalls++;
          throw FirebaseAuthException(code: 'network-request-failed');
        },
        reauthenticate: () async => reauthenticationCalls++,
      );

      expect(error, contains('network-request-failed'));
      expect(deleteCalls, 1);
      expect(reauthenticationCalls, 0);
    });

    test('cancellation preserves the account and reports it', () async {
      var deleteCalls = 0;

      final error = await runAccountDeletion(
        delete: () async {
          deleteCalls++;
          throw FirebaseAuthException(code: 'requires-recent-login');
        },
        reauthenticate: () async => throw const AccountDeletionCancelled(),
      );

      expect(error, contains('cancelled'));
      expect(deleteCalls, 1);
    });
  });
}
