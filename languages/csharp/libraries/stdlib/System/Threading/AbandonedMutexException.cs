using System.Threading;

/// <summary>The exception that is thrown when one thread acquires a `System.Threading.Mutex` object that another thread has abandoned by exiting without releasing it.</summary>
public class AbandonedMutexException : SystemException {

  /// <summary>Gets the abandoned mutex that caused the exception, if known.</summary>
  /// <returns>A `System.Threading.Mutex` object that represents the abandoned mutex, or `null` if the abandoned mutex could not be identified.</returns>
  public Mutex Mutex { get; }

  /// <summary>Gets the index of the abandoned mutex that caused the exception, if known.</summary>
  /// <returns>The index, in the array of wait handles passed to the `erload:System.Threading.WaitHandle.WaitAny` method, of the `System.Threading.Mutex` object that represents the abandoned mutex, or -1 if the index of the abandoned mutex could not be determined.</returns>
  public int MutexIndex { get; }

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with default values.</summary>
  public AbandonedMutexException();

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with a specified index for the abandoned mutex, if applicable, and a `System.Threading.Mutex` object that represents the mutex.</summary>
  /// <param name="location">The index of the abandoned mutex in the array of wait handles if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitAny` method, or -1 if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitOne` or `erload:System.Threading.WaitHandle.WaitAll` methods.</param>
  /// <param name="handle">A `System.Threading.Mutex` object that represents the abandoned mutex.</param>
  public AbandonedMutexException(int location, WaitHandle handle);

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with a specified error message.</summary>
  /// <param name="message">An error message that explains the reason for the exception.</param>
  public AbandonedMutexException(string message);

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with a specified error message and inner exception.</summary>
  /// <param name="message">An error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  public AbandonedMutexException(string message, Exception inner);

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with a specified error message, the inner exception, the index for the abandoned mutex, if applicable, and a `System.Threading.Mutex` object that represents the mutex.</summary>
  /// <param name="message">An error message that explains the reason for the exception.</param>
  /// <param name="inner">The exception that is the cause of the current exception. If the `inner` parameter is not `null`, the current exception is raised in a `catch` block that handles the inner exception.</param>
  /// <param name="location">The index of the abandoned mutex in the array of wait handles if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitAny` method, or -1 if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitOne` or `erload:System.Threading.WaitHandle.WaitAll` methods.</param>
  /// <param name="handle">A `System.Threading.Mutex` object that represents the abandoned mutex.</param>
  public AbandonedMutexException(string message, Exception inner, int location, WaitHandle handle);

  /// <summary>Initializes a new instance of the `System.Threading.AbandonedMutexException` class with a specified error message, the index of the abandoned mutex, if applicable, and the abandoned mutex.</summary>
  /// <param name="message">An error message that explains the reason for the exception.</param>
  /// <param name="location">The index of the abandoned mutex in the array of wait handles if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitAny` method, or -1 if the exception is thrown for the `erload:System.Threading.WaitHandle.WaitOne` or `erload:System.Threading.WaitHandle.WaitAll` methods.</param>
  /// <param name="handle">A `System.Threading.Mutex` object that represents the abandoned mutex.</param>
  public AbandonedMutexException(string message, int location, WaitHandle handle);
}
