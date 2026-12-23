import scala.collection.convert.impl.BinaryTreeStepper

/** Members of `scala.collection.convert.impl.BinaryTreeStepper` from the Scala standard library. */
class BinaryTreeStepper {

  /** Splits the tree at the root by giving everything unrolled on the stack to a new stepper, detaching the root, and leaving the right-hand side of the root unrolled. */
  def trySplit(): Sub

}
