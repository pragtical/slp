/// Built-in types, collections, and other core functionality for every Dart program.
///
/// This library is automatically imported.
library core;

/// The signature of a generic comparison function.
///
/// A comparison function represents an ordering on a type of objects. A total ordering on a type means that for two values, either they are equal or one is greater than the other (and the latter must then be smaller than the former).
typedef Comparator = int Function(T a, T b);

/// Marks a feature as Deprecated until the next release.
const Deprecated deprecated;

/// Check whether two object references are to the same object.
///
/// Dart values, what is stored in variables, are object references. There can be multiple references to the same object.
bool identical(Object? a, Object? b);

/// The identity hash code of `object`.
///
/// Returns the value that the original Object.hashCode would return on this object, even if `hashCode` has been overridden.
int identityHashCode(Object? object);

/// Annotation on instance members which override an interface member.
///
/// Annotations have no effect on the meaning of a Dart program. This annotation is recognized by the Dart analyzer, and it allows the analyzer to provide hints or warnings for some potential problems of an otherwise valid program. As such, the meaning of this annotation is defined by the Dart analyzer.
const Object override;

/// Prints an object to the console.
///
/// On the web, `object` is converted to a string and that string is output to the web console using `console.log`.
void print(Object? object);
