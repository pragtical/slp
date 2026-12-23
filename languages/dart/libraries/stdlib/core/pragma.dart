/// A hint to tools.
///
/// Tools that work with Dart programs may accept hints to guide their behavior as `pragma` annotations on declarations. Each tool decides which hints it accepts, what they mean, and whether and how they apply to sub-parts of the annotated entity.
class pragma {

  /// The name of the hint.
  ///
  /// A string that is recognized by one or more tools, or such a string prefixed by a tool identifier and a colon, which is only recognized by that particular tool.
  String name;

  /// Optional extra data parameterizing the hint.
  Object? options;

  /// Creates a hint named `name` with optional `options`.
  pragma(String name, [ Object? options ]);

}
