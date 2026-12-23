use std::io::IsTerminal;

/// Trait to determine if a descriptor/handle refers to a terminal/tty.
impl IsTerminal {

  /// Returns true if the descriptor/handle refers to a terminal/tty.
  pub fn is_terminal(&self) -> bool { unimplemented!() }

}
