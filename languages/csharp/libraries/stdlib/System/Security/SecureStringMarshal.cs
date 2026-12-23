using System.Security;

/// <summary>Provides a collection of methods for allocating unmanaged memory and copying unmanaged memory blocks.</summary>
public class SecureStringMarshal {

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where the `s` parameter was copied to, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToCoTaskMemAnsi(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object to a block of memory allocated from the unmanaged COM task allocator.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where the `s` parameter was copied to, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToCoTaskMemUnicode(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` into unmanaged memory, converting into ANSI format as it copies.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, to where the `s` parameter was copied, or 0 if a null object was supplied.</returns>
  public static IntPtr SecureStringToGlobalAllocAnsi(SecureString s);

  /// <summary>Copies the contents of a managed `System.Security.SecureString` object into unmanaged memory.</summary>
  /// <param name="s">The managed object to copy.</param>
  /// <exception cref="T:System.ArgumentNullException">The `s` parameter is `null`.</exception>
  /// <exception cref="T:System.OutOfMemoryException">There is insufficient memory available.</exception>
  /// <returns>The address, in unmanaged memory, where `s` was copied, or 0 if `s` is a `System.Security.SecureString` object whose length is 0.</returns>
  public static IntPtr SecureStringToGlobalAllocUnicode(SecureString s);
}
