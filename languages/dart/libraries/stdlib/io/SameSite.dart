import 'dart:io';

/// Cookie cross-site availability configuration.
///
/// The value of Cookie.sameSite, which defines whether an HTTP cookie is available from other sites or not.
class SameSite {

  /// Default value, cookie with this value will generally not be sent on cross-site requests, unless the user is navigated to the original site.
  static const SameSite lax;

  /// Declared by `dart:io`. Use `String name;` on `SameSite`.
  String name;

  /// Cookie with this value will be sent in all requests.
  ///
  /// Cookie.secure must also be set to true, otherwise the `none` value will have no effect.
  static const SameSite none;

  /// Cookie with this value will never be sent on cross-site requests.
  static const SameSite strict;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

  /// Declared by `dart:io`. Use `static const List<SameSite> values;` on `SameSite`.
  static const List<SameSite> values;

}
