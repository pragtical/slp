/**
 * A stack walker.
 */
public class StackWalker {

  /**
   * Returns a `StackWalker` instance.
   * @return a `StackWalker` configured to skip all `hidden frames` and no `class reference` is retained.
   */
  public static StackWalker getInstance();

  /**
   * Returns a `StackWalker` instance with the given option specifying the stack frame information it can access.
   * @param option `stack walking option`
   * @return a `StackWalker` configured with the given option
   */
  public static StackWalker getInstance(Option option);

  /**
   * Returns a `StackWalker` instance with the given `options` specifying the stack frame information it can access.
   * @param options `stack walking options`
   * @return a `StackWalker` configured with the given options
   */
  public static StackWalker getInstance(Set<Option> options);

  /**
   * Returns a `StackWalker` instance with the given `options` specifying the stack frame information it can access.
   * @param options `stack walking options`
   * @param estimateDepth Estimate number of stack frames to be traversed.
   * @return a `StackWalker` configured with the given options
   * @throws IllegalArgumentException if `estimateDepth <= 0`
   */
  public static StackWalker getInstance(Set<Option> options, int estimateDepth);

  /**
   * Applies the given function to the stream of `StackFrame`s for the current thread, traversing from the top frame of the stack, which is the method calling this `walk` method.
   * @param function a function that takes a stream of `stack frames` and returns a result.
   * @return the result of applying the function to the stream of `stack frame`.
   */
  public T walk(Function<? super Stream<StackFrame>, ? extends T> function);

  /**
   * Performs the given action on each element of `StackFrame` stream of the current thread, traversing from the top frame of the stack, which is the method calling this `forEach` method.
   * @param action an action to be performed on each `StackFrame` of the stack of the current thread
   */
  public void forEach(Consumer<? super StackFrame> action);

  /**
   * Gets the `Class` object of the caller who invoked the method that invoked `getCallerClass`.
   * @return `Class` object of the caller's caller invoking this method.
   * @throws UnsupportedOperationException if this `StackWalker` is not configured with `Option.RETAIN_CLASS_REFERENCE`.
   * @throws IllegalCallerException if there is no caller frame, i.e. when this `getCallerClass` method is called from a method which is the last frame on the stack.
   */
  public Class<?> getCallerClass();
}
