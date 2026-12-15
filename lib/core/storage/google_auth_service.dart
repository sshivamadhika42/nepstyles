// import 'dart:convert';
// import 'dart:developer' as developer;

// import 'package:flutter/foundation.dart';
// import 'package:google_sign_in/google_sign_in.dart';
// import 'package:sign_in_with_apple/sign_in_with_apple.dart';

// class SocialAuthService {
//   SocialAuthService._();

//   static final SocialAuthService instance = SocialAuthService._();

//   final GoogleSignIn _googleSignIn = GoogleSignIn.instance;

//   bool _isInitialized = false;

//   static const String _webClientId =
//       '855877718037-8q0kbk4n8jqp307lvt45t9jqarehtmv0.apps.googleusercontent.com';

//   Future<void> _ensureInitialized() async {
//     if (_isInitialized) return;

//     developer.log(
//       'GOOGLE_INIT: Initializing Google Sign-In',
//       name: 'GoogleAuth',
//     );

//     try {
//       await _googleSignIn.initialize(serverClientId: _webClientId);

//       _isInitialized = true;

//       developer.log(
//         'GOOGLE_INIT_SUCCESS: Google Sign-In initialized',
//         name: 'GoogleAuth',
//       );
//     } catch (e, stackTrace) {
//       developer.log(
//         'GOOGLE_INIT_FAILED: $e',
//         name: 'GoogleAuth',
//         error: e,
//         stackTrace: stackTrace,
//       );
//       rethrow;
//     }
//   }

//   Future<String?> signInWithGoogle() async {
//     try {
//       developer.log('GOOGLE_SIGN_IN_STARTED', name: 'GoogleAuth');

//       await _ensureInitialized();

//       developer.log('GOOGLE_AUTHENTICATING', name: 'GoogleAuth');

//       final account = await _googleSignIn.authenticate();

//       developer.log(
//         'GOOGLE_ACCOUNT_RECEIVED: ${account.email}',
//         name: 'GoogleAuth',
//       );

//       final authentication = account.authentication;
//       final idToken = authentication.idToken;

//       developer.log(
//         'GOOGLE_TOKEN_STATUS: ${idToken == null ? "NULL" : "RECEIVED"}',
//         name: 'GoogleAuth',
//       );

//       if (idToken == null || idToken.isEmpty) {
//         throw Exception('Google ID Token is null or empty');
//       }

//       developer.log('GOOGLE_SIGN_IN_SUCCESS', name: 'GoogleAuth');

//       return idToken;
//     } on GoogleSignInException catch (e, stackTrace) {
//       developer.log(
//         'GOOGLE_SIGN_IN_EXCEPTION: ${e.code}',
//         name: 'GoogleAuth',
//         error: e,
//         stackTrace: stackTrace,
//       );

//       developer.log('GOOGLE_EXCEPTION_DETAILS: $e', name: 'GoogleAuth');

//       rethrow;
//     } catch (e, stackTrace) {
//       developer.log(
//         'GOOGLE_UNKNOWN_ERROR: $e',
//         name: 'GoogleAuth',
//         error: e,
//         stackTrace: stackTrace,
//       );
//       rethrow;
//     }
//   }

//   Future<void> signOutGoogle() async {
//     await _ensureInitialized();
//     await _googleSignIn.signOut();
//   }

//   void logAppleIdentityTokenClaims(String identityToken) {
//     if (!kDebugMode) return;

//     final segments = identityToken.split('.');
//     if (segments.length != 3) {
//       developer.log('Apple identity token is not a JWT', name: 'AppleAuth');
//       return;
//     }

//     try {
//       final decodedPayload = jsonDecode(
//         utf8.decode(base64Url.decode(base64Url.normalize(segments[1]))),
//       );
//       if (decodedPayload is! Map) {
//         developer.log(
//           'Apple identity token payload is not a JSON object',
//           name: 'AppleAuth',
//         );
//         return;
//       }

//       final issuer = decodedPayload['iss'];
//       final audience = decodedPayload['aud'];
//       final expiration = decodedPayload['exp'];

//       developer.log(
//         'Apple identity token claims (unverified): '
//         'iss=${issuer is String ? issuer : '<missing>'}, '
//         'aud=${audience is String || audience is List ? audience : '<missing>'}, '
//         'exp=${expiration is num ? expiration : '<missing>'}',
//         name: 'AppleAuth',
//       );
//     } on FormatException {
//       developer.log(
//         'Could not decode Apple identity token claims',
//         name: 'AppleAuth',
//       );
//     }
//   }

//   Future<AuthorizationCredentialAppleID?> signInWithApple() async {
//     try {
//       return await SignInWithApple.getAppleIDCredential(
//         scopes: [
//           AppleIDAuthorizationScopes.email,
//           AppleIDAuthorizationScopes.fullName,
//         ],
//       );
//     } on SignInWithAppleAuthorizationException catch (e) {
//       if (e.code == AuthorizationErrorCode.canceled) {
//         return null;
//       }

//       rethrow;
//     }
//   }
// }
