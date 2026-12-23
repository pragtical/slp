import groovy.console.ui.SystemOutputInterceptor;

/** Use `groovy.console.ui.SystemOutputInterceptor` to access these members. */
class SystemOutputInterceptor {

  /** Threads executing a script should call this method after execution completes in order to unregister the consoleId. */
  void removeConsoleId();

  /** Threads executing a script should call this method at the start of execution in order to set the id of the console that is hosting the thread of execution. This should be called prior to any output that is generated. The consoleId will be passed to the callback. */
  void setConsoleId(int consoleId);

  /** Starts intercepting System.out/System.err */
  void start();

  /** Stops intercepting System.out/System.err, sending output to wherever it was going when this interceptor was created. */
  void stop();

  /** Intercepts output - more common case of byte[] */
  void write(byte[] b, int off, int len);

  /** Intercepts output - single characters */
  void write(int b);

}
