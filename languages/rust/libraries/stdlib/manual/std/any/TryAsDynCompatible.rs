use std::any::TryAsDynCompatible;

/// Trait that is automatically implemented for all dyn Trait<'b, C> + 'a without assoc type bounds. The lifetime parameter should be the same that is used to constrain generic type parameters that are turned into the dyn trait constrained by TryAsDynCompatible.
impl TryAsDynCompatible {

}
