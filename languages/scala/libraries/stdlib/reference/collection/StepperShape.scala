import scala.collection.StepperShape

/** Members of `scala.collection.StepperShape` from the Scala standard library. */
class StepperShape {

  /** Returns the `Int` constant (as defined in the `StepperShape` companion object) for this `StepperShape`. */
  def shape(): StepperShape.Shape

  /** Creates an unboxing primitive sequential Stepper from a boxed `AnyStepper`. This is an identity operation for reference shapes. */
  def seqUnbox(st: AnyStepper[T]): S

  /** Creates an unboxing primitive parallel (i.e. `with EfficientSplit`) Stepper from a boxed `AnyStepper`. This is an identity operation for reference shapes. */
  def parUnbox(st: AnyStepper[T] with EfficientSplit): S with EfficientSplit

}
