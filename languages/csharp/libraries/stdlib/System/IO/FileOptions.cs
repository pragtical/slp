using System.IO;

/// <summary>Represents advanced options for creating a `System.IO.FileStream` object.</summary>
public enum FileOptions {

  /// <summary>Indicates that the system should write through any intermediate cache and go directly to disk.</summary>
  WriteThrough,

  /// <summary>Indicates that no additional options should be used when creating a `System.IO.FileStream` object.</summary>
  None,

  /// <summary>Indicates that a file is encrypted and can be decrypted only by using the same user account used for encryption.</summary>
  Encrypted,

  /// <summary>Indicates that a file is automatically deleted when it is no longer in use.</summary>
  DeleteOnClose,

  /// <summary>Indicates that the file is to be accessed sequentially from beginning to end. The system can use this as a hint to optimize file caching. If an application moves the file pointer for random access, optimum caching may not occur; however, correct operation is still guaranteed. Specifying this flag can increase performance in some cases.</summary>
  SequentialScan,

  /// <summary>Indicates that the file is accessed randomly. The system can use this as a hint to optimize file caching.</summary>
  RandomAccess,

  /// <summary>Indicates that a file can be used for asynchronous reading and writing.</summary>
  Asynchronous,
}
