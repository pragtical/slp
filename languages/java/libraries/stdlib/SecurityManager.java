/**
 * SecurityManager was originally specified to allow an application implement a security policy.
 */
public class SecurityManager {

  /**
   * Constructs a new `SecurityManager`.
   */
  public SecurityManager();

  /**
   * Returns an `AccessControlContext` where the `checkPermission` method always throws an `AccessControlException` and the `getDomainCombiner` method always returns `null`.
   * @return an `AccessControlContext` as specified above
   */
  public Object getSecurityContext();

  /**
   * Throws `SecurityException`.
   * @param perm ignored
   * @throws SecurityException always
   */
  public void checkPermission(Permission perm);

  /**
   * Throws `SecurityException`.
   * @param perm ignored
   * @param context ignored
   * @throws SecurityException always
   */
  public void checkPermission(Permission perm, Object context);

  /**
   * Throws `SecurityException`.
   * @throws SecurityException always
   */
  public void checkCreateClassLoader();

  /**
   * Throws `SecurityException`.
   * @param t ignored
   * @throws SecurityException always
   */
  public void checkAccess(Thread t);

  /**
   * Throws `SecurityException`.
   * @param g ignored
   * @throws SecurityException always
   */
  public void checkAccess(ThreadGroup g);

  /**
   * Throws `SecurityException`.
   * @param status ignored
   * @throws SecurityException always
   */
  public void checkExit(int status);

  /**
   * Throws `SecurityException`.
   * @param cmd ignored
   * @throws SecurityException always
   */
  public void checkExec(String cmd);

  /**
   * Throws `SecurityException`.
   * @param lib ignored
   * @throws SecurityException always
   */
  public void checkLink(String lib);

  /**
   * Throws `SecurityException`.
   * @param fd the system-dependent file descriptor
   * @throws SecurityException always
   */
  public void checkRead(FileDescriptor fd);

  /**
   * Throws `SecurityException`.
   * @param file ignored
   * @throws SecurityException always
   */
  public void checkRead(String file);

  /**
   * Throws `SecurityException`.
   * @param file ignored
   * @param context ignored
   * @throws SecurityException always
   */
  public void checkRead(String file, Object context);

  /**
   * Throws `SecurityException`.
   * @param fd ignored
   * @throws SecurityException always
   */
  public void checkWrite(FileDescriptor fd);

  /**
   * Throws `SecurityException`.
   * @param file ignored
   * @throws SecurityException always
   */
  public void checkWrite(String file);

  /**
   * Throws `SecurityException`.
   * @param file ignored
   * @throws SecurityException always
   */
  public void checkDelete(String file);

  /**
   * Throws `SecurityException`.
   * @param host ignored
   * @param port ignored
   * @throws SecurityException always
   */
  public void checkConnect(String host, int port);

  /**
   * Throws `SecurityException`.
   * @param host ignored
   * @param port ignored
   * @param context ignored
   * @throws SecurityException always
   */
  public void checkConnect(String host, int port, Object context);

  /**
   * Throws `SecurityException`.
   * @param port ignored
   * @throws SecurityException always
   */
  public void checkListen(int port);

  /**
   * Throws `SecurityException`.
   * @param host ignored
   * @param port ignored
   * @throws SecurityException always
   */
  public void checkAccept(String host, int port);

  /**
   * Throws `SecurityException`.
   * @param maddr ignored
   * @throws SecurityException always
   */
  public void checkMulticast(InetAddress maddr);

  /**
   * Throws `SecurityException`.
   * @param maddr ignored
   * @param ttl ignored
   * @throws SecurityException always
   */
  public void checkMulticast(InetAddress maddr, byte ttl);

  /**
   * Throws `SecurityException`.
   * @throws SecurityException always
   */
  public void checkPropertiesAccess();

  /**
   * Throws `SecurityException`.
   * @param key ignored
   * @throws SecurityException always
   */
  public void checkPropertyAccess(String key);

  /**
   * Throws `SecurityException`.
   * @throws SecurityException always
   */
  public void checkPrintJobAccess();

  /**
   * Throws `SecurityException`.
   * @param pkg ignored
   * @throws SecurityException always
   */
  public void checkPackageAccess(String pkg);

  /**
   * Throws `SecurityException`.
   * @param pkg ignored
   * @throws SecurityException always
   */
  public void checkPackageDefinition(String pkg);

  /**
   * Throws `SecurityException`.
   * @throws SecurityException always
   */
  public void checkSetFactory();

  /**
   * Throws `SecurityException`.
   * @param target ignored
   * @throws SecurityException always
   */
  public void checkSecurityAccess(String target);

  /**
   * Returns the current Thread's `ThreadGroup`.
   */
  public ThreadGroup getThreadGroup();
}
