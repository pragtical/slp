import scala.typeConstraints

/** Members of `scala.typeConstraints` from the Scala standard library. */
class Constraints {

  /** Substitute `To` for `From` and `From` for `To` in the type `F[To, From]`, given that `F` is `contraCo`. Essentially swaps `To` and `From` in `ftf`'s type. */
  def substituteBoth(ftf: F[To, From]): F[From, To]

  /** Substitute the `From` in the type `F[From]`, where `F` is `coCon`, for `To`. */
  def substituteCo(ff: F[From]): F[To]

  /** Substitute the `To` in the type `F[To]`, where `F` is `contraCon`, for `From`. */
  def substituteContra(ft: F[To]): F[From]

  /** Coerce a `From` into a `To`. This is guaranteed to be the identity function. */
  def apply(f: From): To

  /** If `From <: To` and `C <: From`, then `C <: To` (subtyping is transitive). */
  def compose(r: C <:< From): C <:< To

  /** If `From <: To` and `To <: C`, then `From <: C` (subtyping is transitive). */
  def andThen(r: To <:< C): From <:< C

  /** Lift this evidence over `coCon` `F`. */
  def liftCo(): F[From] <:< F[To]

  /** Lift this evidence over `contraCon` `F`. */
  def liftContra(): F[To] <:< F[From]

  /** `A =:= A` for all `A` (equality is reflexive). This also provides implicit views `A <:< B` when `A <: B`, because `(A =:= A) <: (A <:< A) <: (A <:< B)`. */
  def refl(): A =:= A

  /** If `A <: B` and `B <: A`, then `A = B` (subtyping is antisymmetric). */
  def antisymm(implicit l: A <:< B, r: B <:< A): A =:= B

  /** If `From = To` then `To = From` (equality is symmetric). */
  def flip(): To =:= From

  /** If `From = To` and `C = From`, then `C = To` (equality is transitive). */
  def compose(r: C =:= From): C =:= To

  /** If `From = To` and `To = C`, then `From = C` (equality is transitive). */
  def andThen(r: To =:= C): From =:= C

  /** Lift this evidence over the type constructor `F`, but flipped. */
  def liftContra(): F[To] =:= F[From]

}
