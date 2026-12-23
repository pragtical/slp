using System.Runtime;

/// <summary>Checks for sufficient memory resources before executing an operation. This class cannot be inherited.</summary>
public class MemoryFailPoint : CriticalFinalizerObject {

  /// <summary>Initializes a new instance of the `System.Runtime.MemoryFailPoint` class, specifying the amount of memory required for successful execution.</summary>
  /// <param name="sizeInMegabytes">The required memory size, in megabytes. This must be a positive value.</param>
  /// <exception cref="T:System.ArgumentOutOfRangeException">The specified memory size is negative or 0.</exception>
  /// <exception cref="T:System.InsufficientMemoryException">There is insufficient memory to begin execution of the code protected by the gate.</exception>
  public MemoryFailPoint(int sizeInMegabytes);

  /// <summary>Releases all resources used by the `System.Runtime.MemoryFailPoint`.</summary>
  public void Dispose();
}
