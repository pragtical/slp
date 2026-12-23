using System.Runtime.CompilerServices;

/// <summary>Use `AsyncHelpers` from `System.Runtime.CompilerServices.AsyncHelpers`.</summary>
public class AsyncHelpers {

  /// <summary>Call `AsyncHelpers.UnsafeAwaitAwaiter(awaiter)`.</summary>
  public static void UnsafeAwaitAwaiter<TAwaiter>(TAwaiter awaiter);

  /// <summary>Call `AsyncHelpers.AwaitAwaiter(awaiter)`.</summary>
  public static void AwaitAwaiter<TAwaiter>(TAwaiter awaiter);

  /// <summary>Call `AsyncHelpers.Await(task)`.</summary>
  public static void Await(Task task);

  /// <summary>Call `AsyncHelpers.Await(task)` to obtain a `T` value.</summary>
  public static T Await<T>(Task<T> task);

  /// <summary>Call `AsyncHelpers.Await(task)`.</summary>
  public static void Await(ValueTask task);

  /// <summary>Call `AsyncHelpers.Await(task)` to obtain a `T` value.</summary>
  public static T Await<T>(ValueTask<T> task);

  /// <summary>Call `AsyncHelpers.Await(configuredAwaitable)`.</summary>
  public static void Await(ConfiguredTaskAwaitable configuredAwaitable);

  /// <summary>Call `AsyncHelpers.Await(configuredAwaitable)`.</summary>
  public static void Await(ConfiguredValueTaskAwaitable configuredAwaitable);

  /// <summary>Call `AsyncHelpers.Await(configuredAwaitable)` to obtain a `T` value.</summary>
  public static T Await<T>(ConfiguredTaskAwaitable<T> configuredAwaitable);

  /// <summary>Call `AsyncHelpers.Await(configuredAwaitable)` to obtain a `T` value.</summary>
  public static T Await<T>(ConfiguredValueTaskAwaitable<T> configuredAwaitable);

  /// <summary>Call `AsyncHelpers.HandleAsyncEntryPoint(task)`.</summary>
  public static void HandleAsyncEntryPoint(Task task);

  /// <summary>Call `AsyncHelpers.HandleAsyncEntryPoint(task)` to obtain a `int` value.</summary>
  public static int HandleAsyncEntryPoint(Task<int> task);
}
