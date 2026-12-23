import 'dart:ffi';

/// Marker interface for objects which should not be finalized too soon.
///
/// Any local variable with a static type that includes `Finalizable` is guaranteed to be alive until execution exits the code block where the variable is in scope.
class Finalizable {

}
