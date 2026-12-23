/**
 * A thread is a thread of execution in a program.
 */
public class Thread extends Runnable {

  /**
   * The minimum priority that a thread can have.
   */
  public static final int MIN_PRIORITY;

  /**
   * The default priority that is assigned to a thread.
   */
  public static final int NORM_PRIORITY;

  /**
   * The maximum priority that a thread can have.
   */
  public static final int MAX_PRIORITY;

  /**
   * Returns the Thread object for the current thread.
   * @return the current thread
   */
  public static Thread currentThread();

  /**
   * A hint to the scheduler that the current thread is willing to yield its current use of a processor.
   */
  public static void yield();

  /**
   * Causes the currently executing thread to sleep (temporarily cease execution) for the specified number of milliseconds, subject to the precision and accuracy of system timers and schedulers.
   * @param millis the length of time to sleep in milliseconds
   * @throws IllegalArgumentException if the value of `millis` is negative
   * @throws InterruptedException if any thread has interrupted the current thread. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public static void sleep(long millis);

  /**
   * Causes the currently executing thread to sleep (temporarily cease execution) for the specified number of milliseconds plus the specified number of nanoseconds, subject to the precision and accuracy of system timers and schedulers.
   * @param millis the length of time to sleep in milliseconds
   * @param nanos `0-999999` additional nanoseconds to sleep
   * @throws IllegalArgumentException if the value of `millis` is negative, or the value of `nanos` is not in the range `0-999999`
   * @throws InterruptedException if any thread has interrupted the current thread. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public static void sleep(long millis, int nanos);

  /**
   * Causes the currently executing thread to sleep (temporarily cease execution) for the specified duration, subject to the precision and accuracy of system timers and schedulers.
   * @param duration the duration to sleep
   * @throws InterruptedException if the current thread is interrupted while sleeping. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public static void sleep(Duration duration);

  /**
   * Indicates that the caller is momentarily unable to progress, until the occurrence of one or more actions on the part of other activities.
   */
  public static void onSpinWait();

  /**
   * Returns a builder for creating a platform `Thread` or `ThreadFactory` that creates platform threads.
   * @return A builder for creating `Thread` or `ThreadFactory` objects.
   */
  public static Builder.OfPlatform ofPlatform();

  /**
   * Returns a builder for creating a virtual `Thread` or `ThreadFactory` that creates virtual threads.
   * @return A builder for creating `Thread` or `ThreadFactory` objects.
   */
  public static Builder.OfVirtual ofVirtual();

  /**
   * Initializes a new platform `Thread`.
   */
  public Thread();

  /**
   * Initializes a new platform `Thread`.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this classes `run` method does nothing.
   */
  public Thread(Runnable task);

  /**
   * Initializes a new platform `Thread`.
   * @param group the thread group. If `null` the group is set to the current thread's thread group.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this thread's run method is invoked.
   */
  public Thread(ThreadGroup group, Runnable task);

  /**
   * Initializes a new platform `Thread`.
   * @param name the name of the new thread
   */
  public Thread(String name);

  /**
   * Initializes a new platform `Thread`.
   * @param group the thread group. If `null`, the group is set to the current thread's thread group.
   * @param name the name of the new thread
   */
  public Thread(ThreadGroup group, String name);

  /**
   * Initializes a new platform `Thread`.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this thread's run method is invoked.
   * @param name the name of the new thread
   */
  public Thread(Runnable task, String name);

  /**
   * Initializes a new platform `Thread` so that it has `task` as its run object, has the specified `name` as its name, and belongs to the thread group referred to by `group`.
   * @param group the thread group. If `null`, the group is set to the current thread's thread group.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this thread's run method is invoked.
   * @param name the name of the new thread
   */
  public Thread(ThreadGroup group, Runnable task, String name);

  /**
   * Initializes a new platform `Thread` so that it has `task` as its run object, has the specified `name` as its name, and belongs to the thread group referred to by `group`, and has the specified stack size.
   * @param group the thread group. If `null`, the group is set to the current thread's thread group.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this thread's run method is invoked.
   * @param name the name of the new thread
   * @param stackSize the desired stack size for the new thread, or zero to indicate that this parameter is to be ignored.
   */
  public Thread(ThreadGroup group, Runnable task, String name, long stackSize);

  /**
   * Initializes a new platform `Thread` so that it has `task` as its run object, has the specified `name` as its name, belongs to the thread group referred to by `group`, has the specified `stackSize`, and inherits initial values for `inheritable thread-local` variables if `inheritThreadLocals` is `true`.
   * @param group the thread group. If `null`, the group is set to the current thread's thread group.
   * @param task the object whose `run` method is invoked when this thread is started. If `null`, this thread's run method is invoked.
   * @param name the name of the new thread
   * @param stackSize the desired stack size for the new thread, or zero to indicate that this parameter is to be ignored
   * @param inheritInheritableThreadLocals if `true`, inherit initial values for inheritable thread-locals from the constructing thread, otherwise no initial values are inherited
   */
  public Thread(ThreadGroup group, Runnable task, String name, long stackSize, boolean inheritInheritableThreadLocals);

  /**
   * Creates a virtual thread to execute a task and schedules it to execute.
   * @param task the object to run when the thread executes
   * @return a new, and started, virtual thread
   */
  public static Thread startVirtualThread(Runnable task);

  /**
   * Returns `true` if this thread is a virtual thread.
   * @return `true` if this thread is a virtual thread
   */
  public boolean isVirtual();

  /**
   * Schedules this thread to begin execution.
   * @throws IllegalThreadStateException if the thread was already started
   */
  public void start();

  /**
   * This method is run by the thread when it executes.
   */
  public void run();

  /**
   * Interrupts this thread.
   */
  public void interrupt();

  /**
   * Tests whether the current thread has been interrupted.
   * @return `true` if the current thread has been interrupted; `false` otherwise.
   */
  public static boolean interrupted();

  /**
   * Tests whether this thread has been interrupted.
   * @return `true` if this thread has been interrupted; `false` otherwise.
   */
  public boolean isInterrupted();

  /**
   * Tests if this thread is alive.
   * @return `true` if this thread is alive; `false` otherwise.
   */
  public boolean isAlive();

  /**
   * Changes the priority of this thread.
   * @param newPriority the new thread priority
   * @throws IllegalArgumentException if the priority is not in the range `MIN_PRIORITY` to `MAX_PRIORITY`.
   */
  public void setPriority(int newPriority);

  /**
   * Returns this thread's priority.
   * @return this thread's priority.
   */
  public int getPriority();

  /**
   * Changes the name of this thread to be equal to the argument `name`.
   * @param name the new name for this thread.
   */
  public void setName(String name);

  /**
   * Returns this thread's name.
   * @return this thread's name.
   */
  public String getName();

  /**
   * Returns the thread's thread group or `null` if the thread has terminated.
   * @return this thread's thread group or `null`
   */
  public ThreadGroup getThreadGroup();

  /**
   * Returns an estimate of the number of `live` platform threads in the current thread's thread group and its subgroups.
   * @return an estimate of the number of live platform threads in the current thread's thread group and in any other thread group that has the current thread's thread group as an ancestor
   */
  public static int activeCount();

  /**
   * Copies into the specified array every `live` platform thread in the current thread's thread group and its subgroups.
   * @param tarray an array into which to put the list of threads
   * @return the number of threads put into the array
   */
  public static int enumerate(Thread[] tarray);

  /**
   * Waits at most `millis` milliseconds for this thread to terminate.
   * @param millis the time to wait in milliseconds
   * @throws IllegalArgumentException if the value of `millis` is negative
   * @throws InterruptedException if any thread has interrupted the current thread. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void join(long millis);

  /**
   * Waits at most `millis` milliseconds plus `nanos` nanoseconds for this thread to terminate.
   * @param millis the time to wait in milliseconds
   * @param nanos `0-999999` additional nanoseconds to wait
   * @throws IllegalArgumentException if the value of `millis` is negative, or the value of `nanos` is not in the range `0-999999`
   * @throws InterruptedException if any thread has interrupted the current thread. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void join(long millis, int nanos);

  /**
   * Waits for this thread to terminate.
   * @throws InterruptedException if any thread has interrupted the current thread. The interrupted status of the current thread is cleared when this exception is thrown.
   */
  public void join();

  /**
   * Waits for this thread to terminate for up to the given waiting duration.
   * @param duration the maximum duration to wait
   * @return `true` if the thread has terminated, `false` if the thread has not terminated
   * @throws InterruptedException if the current thread is interrupted while waiting. The interrupted status of the current thread is cleared when this exception is thrown.
   * @throws IllegalThreadStateException if this thread has not been started.
   */
  public boolean join(Duration duration);

  /**
   * Prints a stack trace of the current thread to the standard error stream.
   */
  public static void dumpStack();

  /**
   * Marks this thread as either a daemon or non-daemon thread.
   * @param on if `true`, marks this thread as a daemon thread
   * @throws IllegalArgumentException if this is a virtual thread and `on` is false
   * @throws IllegalThreadStateException if this thread is `alive`
   */
  public void setDaemon(boolean on);

  /**
   * Tests if this thread is a daemon thread.
   * @return `true` if this thread is a daemon thread; `false` otherwise.
   */
  public boolean isDaemon();

  /**
   * Does nothing.
   */
  public void checkAccess();

  /**
   * Returns a string representation of this thread.
   * @return a string representation of this thread.
   */
  public String toString();

  /**
   * Returns the context `ClassLoader` for this thread.
   * @return the context `ClassLoader` for this thread, or `null` indicating the system class loader (or, failing that, the bootstrap class loader)
   */
  public ClassLoader getContextClassLoader();

  /**
   * Sets the context `ClassLoader` for this thread.
   * @param cl the context ClassLoader for this Thread, or null indicating the system class loader (or, failing that, the bootstrap class loader)
   */
  public void setContextClassLoader(ClassLoader cl);

  /**
   * Returns `true` if and only if the current thread holds the monitor lock on the specified object.
   * @param obj the object on which to test lock ownership
   * @return `true` if the current thread holds the monitor lock on the specified object.
   */
  public static boolean holdsLock(Object obj);

  /**
   * Returns an array of stack trace elements representing the stack dump of this thread.
   * @return an array of `StackTraceElement`, each represents one stack frame.
   */
  public StackTraceElement[] getStackTrace();

  /**
   * Returns a map of stack traces for all live platform threads.
   * @return a `Map` from `Thread` to an array of `StackTraceElement` that represents the stack trace of the corresponding thread.
   */
  public static Map<Thread, StackTraceElement[]> getAllStackTraces();

  /**
   * Returns the identifier of this Thread.
   * @return this thread's ID
   */
  public long getId();

  /**
   * Returns the identifier of this Thread.
   * @return this thread's ID
   */
  public long threadId();

  /**
   * Returns the state of this thread.
   * @return this thread's state.
   */
  public State getState();

  /**
   * Set the default handler invoked when a thread abruptly terminates due to an uncaught exception, and no other handler has been defined for that thread.
   * @param ueh the object to use as the default uncaught exception handler. If `null` then there is no default handler.
   */
  public static void setDefaultUncaughtExceptionHandler(UncaughtExceptionHandler ueh);

  /**
   * Returns the default handler invoked when a thread abruptly terminates due to an uncaught exception.
   * @return the default uncaught exception handler for all threads
   */
  public static UncaughtExceptionHandler getDefaultUncaughtExceptionHandler();

  /**
   * Returns the handler invoked when this thread abruptly terminates due to an uncaught exception.
   * @return the uncaught exception handler for this thread
   */
  public UncaughtExceptionHandler getUncaughtExceptionHandler();

  /**
   * Set the handler invoked when this thread abruptly terminates due to an uncaught exception.
   * @param ueh the object to use as this thread's uncaught exception handler. If `null` then this thread has no explicit handler.
   */
  public void setUncaughtExceptionHandler(UncaughtExceptionHandler ueh);
}
