import haxe.ds.Either;

/** Either represents values which are either of type L (Left) or type R (Right). */
enum Either {

  /** Construct a `Either` value with `Left(v:L)`. */
  Left(v:L);

  /** Construct a `Either` value with `Right(v:R)`. */
  Right(v:R);

}
