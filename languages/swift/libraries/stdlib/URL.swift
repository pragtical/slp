import Foundation

/// A resource location. For a filesystem path, construct a file URL before adding
/// components.
class URL {
  /// Read the complete string representation, including the scheme and any query.
  var absoluteString: String
  /// Read the filesystem path represented by the object.
  var path: String
  /// Create a URL with an additional path component. The receiver stays unchanged.
  func appendingPathComponent(_ pathComponent: String) -> URL
  /// Read the final component of the URL path.
  var lastPathComponent: String
}
