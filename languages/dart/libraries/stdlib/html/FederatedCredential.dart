import 'dart:html';

/// Use `FederatedCredential` from `dart:html` as a class type.
class FederatedCredential extends Credential implements CredentialUserData {

  /// Declared by `dart:html`. Use `FederatedCredential(Map data);` on `FederatedCredential`.
  FederatedCredential(Map data);

  /// Declared by `dart:html`. Use `String? iconUrl;` on `FederatedCredential`.
  String? iconUrl;

  /// Declared by `dart:html`. Use `String? name;` on `FederatedCredential`.
  String? name;

  /// Declared by `dart:html`. Use `String? protocol;` on `FederatedCredential`.
  String? protocol;

  /// Declared by `dart:html`. Use `String? provider;` on `FederatedCredential`.
  String? provider;

}
