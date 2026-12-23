import groovy.concurrent.AsyncScope;

/** Use `groovy.concurrent.AsyncScope` to access these members. */
class AsyncScope {

  /** Launches a child task within this scope. The task's lifetime is bound to the scope: when the scope is closed, all incomplete child tasks are cancelled. */
  <T> public Awaitable<T> async(Supplier<T> supplier);

  /** Cancels all child tasks. */
  void cancelAll();

  /** Closes the scope, waiting for all child tasks to complete. If any child failed and fail-fast is enabled, remaining children are cancelled and the first failure is rethrown. */
  void close();

  /** Creates a new scope with the default executor and fail-fast enabled. */
  static AsyncScope create();

  /** Creates a new scope with the given executor and fail-fast enabled. */
  static AsyncScope create(Executor executor);

  /** Creates a new scope with the given executor and failure policy. */
  static AsyncScope create(Executor executor, boolean failFast);

  /** Returns the scope currently bound to this thread, or null. */
  static AsyncScope current();

  /** Returns the number of tracked child tasks (including completed ones that have not yet been pruned). */
  int getChildCount();

  /** Returns the parent scope, or null if this is a root scope. */
  AsyncScope getParent();

  /** Executes the supplier with the given scope installed as current, restoring the previous binding afterwards. */
  <T> public static T withCurrent(AsyncScope scope, Supplier<T> supplier);

  /** Creates a scope, executes the body within it, and ensures the scope is closed on exit. The body receives the scope as its argument for launching child tasks. */
  <T> public static T withScope(Function<AsyncScope, T> body);

  /** Creates a scope with a timeout. If the body does not complete within the specified duration, all child tasks are cancelled and the scope throws TimeoutException. */
  <T> public static T withScope(Duration timeout, Function<AsyncScope, T> body);

  /** Creates a scope with the given executor, executes the body, and ensures the scope is closed on exit. */
  <T> public static T withScope(Executor executor, Function<AsyncScope, T> body);

  /** Creates a scope with the given executor and a timeout. */
  <T> public static T withScope(Executor executor, Duration timeout, Function<AsyncScope, T> body);

}
