/// The annotation `@Deprecated('migration')` marks a feature as deprecated.
///
/// The annotation deprecated is a shorthand for deprecating until an unspecified "next release" without migration instructions.
class Deprecated {

  /// Creates an annotation which deprecates extending a class.
  ///
  /// The annotation can be used on `class` declarations which can currently be extended, so they are not marked `final`, `sealed`, or `interface`, but where the ability to extend will be removed in a later release.
  Deprecated.extend([ String? message ]);

  /// Creates an annotation which deprecates implementing a class or mixin.
  ///
  /// The annotation can be used on `class` or `mixin` declarations whose interface can currently be implemented, so they are not marked `final`, `sealed`, or `base`, but where the ability to implement will be removed in a later release.
  Deprecated.implement([ String? message ]);

  /// Creates an annotation which deprecates instantiating a class.
  ///
  /// The annotation can be used on `class` declarations which can currently be instantiated, so they are not marked `abstract` or `sealed`, but where the ability to instantiate will be removed in a later release.
  Deprecated.instantiate([ String? message ]);

  /// Creates an annotation which deprecates mixing in a class.
  ///
  /// The annotation can be used on `class` declarations which can currently be mixed in, so they are marked `mixin`, but where the ability to mix in will be removed in a later release.
  Deprecated.mixin([ String? message ]);

  /// Creates a deprecation annotation which specifies the migration path and expiration of the annotated feature.
  ///
  /// The `message` is displayed as part of the warning. The message should be aimed at the programmer using the annotated feature, and should recommend an alternative (if available), and say when this feature is expected to be removed if that is sooner or later than the next major version.
  Deprecated(String? message);

  /// Creates an annotation which deprecates omitting an argument for the annotated parameter.
  ///
  /// The annotation can be used on optional parameters of methods, constructors, or top-level functions, indicating the parameter will be required in a later release.
  Deprecated.optional([ String? message ]);

  /// Creates an annotation which deprecates subclassing (implementing or extending) a class.
  ///
  /// The annotation can be used on `class` and `mixin` declarations which can currently be subclassed, so they are not marked `final`, or `sealed`, but where the ability to subclass will be removed in a later release.
  Deprecated.subclass([ String? message ]);

  /// Message provided to the user when they use the deprecated feature.
  ///
  /// The message should explain how to migrate away from the feature if an alternative is available, and when the deprecated feature is expected to be removed.
  String? message;

  /// A string representation of this object.
  ///
  /// Some classes have a default textual representation, often paired with a static `parse` function (like int.parse). These classes will provide the textual representation as their string representation.
  String toString();

}
