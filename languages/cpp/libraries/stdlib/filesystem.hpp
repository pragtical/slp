/// Standard library namespace. Include the appropriate header and qualify names with
/// `std::`.
namespace std {
  /// Operations on paths and files. Filesystem queries can fail if permissions or directory
  /// contents change.
  namespace filesystem {
    /// Check whether the path resolves to an existing entry. A successful check does not
    /// guarantee a later open will succeed.
    bool exists(const path &p);
    /// Read the process working directory used to resolve relative paths.
    path current_path();
    /// Test whether the path resolves to a directory.
    bool is_directory(const path &p);
    /// Return a regular file’s size in bytes. Use an error-code overload when a missing path is
    /// expected.
    uintmax_t file_size(const path &p);
  }
}
