import groovy.concurrent.ParallelScope;

/** Use `groovy.concurrent.ParallelScope` to access these members. */
class ParallelScope {

  /** Executes the body within a scope backed by the given pool. */
  <T> public static T withPool(Pool pool, Function<AsyncScope, T> body);

  /** Creates a fixed-size pool, executes the body within a scoped context, and shuts down the pool on exit. */
  <T> public static T withPool(int threads, Function<AsyncScope, T> body);

}
