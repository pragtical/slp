use std::ops::Try;

/// The ? operator and try {} blocks.
impl Try {

  /// Used in ? to decide whether the operator should produce a value (because this returned ControlFlow::Continue) or propagate a value back to the caller (because this returned ControlFlow::Break).
  pub fn branch(self) -> ControlFlow<Self::Residual, Self::Output> { unimplemented!() }

  /// Constructs the type from its Output type.
  pub fn from_output(output: Self::Output) -> Self { unimplemented!() }

}
