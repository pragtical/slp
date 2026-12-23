import groovy.concurrent.AwaitableAdapterRegistry;

/** Use `groovy.concurrent.AwaitableAdapterRegistry` to access these members. */
class AwaitableAdapterRegistry {

  /** Registers an adapter at the highest priority (before SPI-loaded adapters). */
  static void register(AwaitableAdapter adapter);

  /** Converts the given source to an Iterable for for await. */
  <T> public static Iterable<T> toIterable(Object source);

  /** Removes a previously registered adapter. */
  static void unregister(AwaitableAdapter adapter);

}
