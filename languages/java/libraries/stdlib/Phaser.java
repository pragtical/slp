import java.util.concurrent.Phaser;

/**
 * A reusable synchronization barrier, similar in functionality to `CyclicBarrier` and `CountDownLatch` but supporting more flexible usage.
 */
public class Phaser {

  /**
   * Creates a new phaser with no initially registered parties, no parent, and initial phase number 0.
   */
  public Phaser();

  /**
   * Creates a new phaser with the given number of registered unarrived parties, no parent, and initial phase number 0.
   * @param parties the number of parties required to advance to the next phase
   * @throws IllegalArgumentException if parties less than zero or greater than the maximum number of parties supported
   */
  public Phaser(int parties);

  /**
   * Equivalent to `Phaser(parent, 0)`.
   * @param parent the parent phaser
   */
  public Phaser(Phaser parent);

  /**
   * Creates a new phaser with the given parent and number of registered unarrived parties.
   * @param parent the parent phaser
   * @param parties the number of parties required to advance to the next phase
   * @throws IllegalArgumentException if parties less than zero or greater than the maximum number of parties supported
   */
  public Phaser(Phaser parent, int parties);

  /**
   * Adds a new unarrived party to this phaser.
   * @return the arrival phase number to which this registration applied. If this value is negative, then this phaser has terminated, in which case registration has no effect.
   * @throws IllegalStateException if attempting to register more than the maximum supported number of parties
   */
  public int register();

  /**
   * Adds the given number of new unarrived parties to this phaser.
   * @param parties the number of additional parties required to advance to the next phase
   * @return the arrival phase number to which this registration applied. If this value is negative, then this phaser has terminated, in which case registration has no effect.
   * @throws IllegalStateException if attempting to register more than the maximum supported number of parties
   * @throws IllegalArgumentException if `parties < 0`
   */
  public int bulkRegister(int parties);

  /**
   * Arrives at this phaser, without waiting for others to arrive.
   * @return the arrival phase number, or a negative value if terminated
   * @throws IllegalStateException if not terminated and the number of unarrived parties would become negative
   */
  public int arrive();

  /**
   * Arrives at this phaser and deregisters from it without waiting for others to arrive.
   * @return the arrival phase number, or a negative value if terminated
   * @throws IllegalStateException if not terminated and the number of registered or unarrived parties would become negative
   */
  public int arriveAndDeregister();

  /**
   * Arrives at this phaser and awaits others.
   * @return the arrival phase number, or the (negative) `current phase` if terminated
   * @throws IllegalStateException if not terminated and the number of unarrived parties would become negative
   */
  public int arriveAndAwaitAdvance();

  /**
   * Awaits the phase of this phaser to advance from the given phase value, returning immediately if the current phase is not equal to the given phase value or this phaser is terminated.
   * @param phase an arrival phase number, or negative value if terminated; this argument is normally the value returned by a previous call to `arrive` or `arriveAndDeregister`.
   * @return the next arrival phase number, or the argument if it is negative, or the (negative) `current phase` if terminated
   */
  public int awaitAdvance(int phase);

  /**
   * Awaits the phase of this phaser to advance from the given phase value, throwing `InterruptedException` if interrupted while waiting, or returning immediately if the current phase is not equal to the given phase value or this phaser is terminated.
   * @param phase an arrival phase number, or negative value if terminated; this argument is normally the value returned by a previous call to `arrive` or `arriveAndDeregister`.
   * @return the next arrival phase number, or the argument if it is negative, or the (negative) `current phase` if terminated
   * @throws InterruptedException if thread interrupted while waiting
   */
  public int awaitAdvanceInterruptibly(int phase);

  /**
   * Awaits the phase of this phaser to advance from the given phase value or the given timeout to elapse, throwing `InterruptedException` if interrupted while waiting, or returning immediately if the current phase is not equal to the given phase value or this phaser is terminated.
   * @param phase an arrival phase number, or negative value if terminated; this argument is normally the value returned by a previous call to `arrive` or `arriveAndDeregister`.
   * @param timeout how long to wait before giving up, in units of `unit`
   * @param unit a `TimeUnit` determining how to interpret the `timeout` parameter
   * @return the next arrival phase number, or the argument if it is negative, or the (negative) `current phase` if terminated
   * @throws InterruptedException if thread interrupted while waiting
   * @throws TimeoutException if timed out while waiting
   */
  public int awaitAdvanceInterruptibly(int phase, long timeout, TimeUnit unit);

  /**
   * Forces this phaser to enter termination state.
   */
  public void forceTermination();

  /**
   * Returns the current phase number.
   * @return the phase number, or a negative value if terminated
   */
  public int getPhase();

  /**
   * Returns the number of parties registered at this phaser.
   * @return the number of parties
   */
  public int getRegisteredParties();

  /**
   * Returns the number of registered parties that have arrived at the current phase of this phaser.
   * @return the number of arrived parties
   */
  public int getArrivedParties();

  /**
   * Returns the number of registered parties that have not yet arrived at the current phase of this phaser.
   * @return the number of unarrived parties
   */
  public int getUnarrivedParties();

  /**
   * Returns the parent of this phaser, or `null` if none.
   * @return the parent of this phaser, or `null` if none
   */
  public Phaser getParent();

  /**
   * Returns the root ancestor of this phaser, which is the same as this phaser if it has no parent.
   * @return the root ancestor of this phaser
   */
  public Phaser getRoot();

  /**
   * Returns `true` if this phaser has been terminated.
   * @return `true` if this phaser has been terminated
   */
  public boolean isTerminated();

  /**
   * Returns a string identifying this phaser, as well as its state.
   * @return a string identifying this phaser, as well as its state
   */
  public String toString();
}
