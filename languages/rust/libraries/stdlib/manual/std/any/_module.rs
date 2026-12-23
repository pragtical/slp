use std::any::try_as_dyn;
/// Returns Some(&U) if T can be coerced to the dyn trait type U. Otherwise, it returns None.
pub fn try_as_dyn(t: &T) -> Option<&U>where T: 'a + ?Sized, U: TryAsDynCompatible<'a> + ?Sized, { unimplemented!() }

use std::any::try_as_dyn_mut;
/// Returns Some(&mut U) if T can be coerced to the dyn trait type U. Otherwise, it returns None.
pub fn try_as_dyn_mut(t: &mut T) -> Option<&mut U>where T: 'a + ?Sized, U: TryAsDynCompatible<'a> + ?Sized, { unimplemented!() }

use std::any::type_name;
/// Returns the name of a type as a string slice.
pub fn type_name() -> &'static strwhere T: ?Sized, { unimplemented!() }

use std::any::type_name_of_val;
/// Returns the type name of the pointed-to value as a string slice.
pub fn type_name_of_val(_val: &T) -> &'static strwhere T: ?Sized, { unimplemented!() }
