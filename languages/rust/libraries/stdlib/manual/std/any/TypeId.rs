use std::any::TypeId;

/// A TypeId represents a globally unique identifier for a type.
impl TypeId {

  /// When called on a TypeId representing an array this returns the length of the array in all other cases this returns zero.
  pub fn array_len(self) -> usize { unimplemented!() }

  /// Use `std::any::TypeId::borrow(&self)` to obtain `&T`.
  pub fn borrow(&self) -> &T { unimplemented!() }

  /// Use `std::any::TypeId::borrow_mut(&mut self)` to obtain `&mut T`.
  pub fn borrow_mut(&mut self) -> &mut T { unimplemented!() }

  /// Use `std::any::TypeId::clamp(self, min: Self, max: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn clamp(self, min: Self, max: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::any::TypeId::clamp_to(self, range: R)` to obtain `Selfwhere Self: Sized, R: ClampBounds<Self>,`.
  pub fn clamp_to(self, range: R) -> Selfwhere Self: Sized, R: ClampBounds<Self>, { unimplemented!() }

  /// Use `std::any::TypeId::clone(&self)` to obtain `TypeId`.
  pub fn clone(&self) -> TypeId { unimplemented!() }

  /// Use `std::any::TypeId::clone_from(&mut self, source: &Self)` to obtain `()`.
  pub fn clone_from(&mut self, source: &Self) -> () { unimplemented!() }

  /// Use `std::any::TypeId::clone_into(&self, target: &mut T)` to obtain `()`.
  pub fn clone_into(&self, target: &mut T) -> () { unimplemented!() }

  /// Use `std::any::TypeId::clone_to_uninit(&self, dest: *mut u8)` to obtain `()`.
  pub fn clone_to_uninit(&self, dest: *mut u8) -> () { unimplemented!() }

  /// Use `std::any::TypeId::cmp(&self, other: &TypeId)` to obtain `Ordering`.
  pub fn cmp(&self, other: &TypeId) -> Ordering { unimplemented!() }

  /// When called on a TypeId representing an array or slice this returns the type of each element otherwise this returns None.
  pub fn element_ty(self) -> Option<TypeId> { unimplemented!() }

  /// Use `std::any::TypeId::eq(&self, other: &TypeId)` to obtain `bool`.
  pub fn eq(&self, other: &TypeId) -> bool { unimplemented!() }

  /// Returns the field representing type at the given index of the type represented by this TypeId.
  pub fn field(self, variant_index: usize, field_index: usize) -> FieldId { unimplemented!() }

  /// Returns the number of fields at the given variant_index of the type represented by this TypeId.
  pub fn fields(self, variant_index: usize) -> usize { unimplemented!() }

  /// Use `std::any::TypeId::fmt(&self, f: &mut Formatter<'_>)` to obtain `Result<(), Error>`.
  pub fn fmt(&self, f: &mut Formatter<'_>) -> Result<(), Error> { unimplemented!() }

  /// Returns the argument unchanged.
  pub fn from(t: T) -> T { unimplemented!() }

  /// Given a TypeId that represents a function pointer returns an FnPtr. When called on something else this returns None.
  pub fn function_ptr(self) -> Option<FnPtr> { unimplemented!() }

  /// Use `std::any::TypeId::ge(&self, other: &Rhs)` to obtain `bool`.
  pub fn ge(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns a list of generic parameters of the type. Returns an empty slice for everything that doesn’t have generics.
  pub fn generics(self) -> &'static [Generic] { unimplemented!() }

  /// Use `std::any::TypeId::gt(&self, other: &Rhs)` to obtain `bool`.
  pub fn gt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::any::TypeId::hash(&self, state: &mut H)` to obtain `()`.
  pub fn hash(&self, state: &mut H) -> () { unimplemented!() }

  /// Use `std::any::TypeId::hash_slice(data: &[Self], state: &mut H)` to obtain `()`.
  pub fn hash_slice(data: &[Self], state: &mut H) -> () { unimplemented!() }

  /// Compute the type information of a concrete type. It can only be called at compile time.
  pub fn info(self) -> Type { unimplemented!() }

  /// Calls U::from(self).
  pub fn into(self) -> U { unimplemented!() }

  /// Returns true if the type represented by this TypeId is an signed integer.
  pub fn is_signed(self) -> bool { unimplemented!() }

  /// Use `std::any::TypeId::le(&self, other: &Rhs)` to obtain `bool`.
  pub fn le(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::any::TypeId::lt(&self, other: &Rhs)` to obtain `bool`.
  pub fn lt(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Use `std::any::TypeId::max(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn max(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::any::TypeId::min(self, other: Self)` to obtain `Selfwhere Self: Sized,`.
  pub fn min(self, other: Self) -> Selfwhere Self: Sized, { unimplemented!() }

  /// Use `std::any::TypeId::ne(&self, other: &Rhs)` to obtain `bool`.
  pub fn ne(&self, other: &Rhs) -> bool { unimplemented!() }

  /// Returns whether a type is marked with #[non_exhaustive]. Returns false for everything but adts.
  pub fn non_exhaustive(self) -> bool { unimplemented!() }

  /// Returns the TypeId of the generic type parameter.
  pub fn of() -> TypeIdwhere T: 'static + ?Sized, { unimplemented!() }

  /// Use `std::any::TypeId::partial_cmp(&self, other: &TypeId)` to obtain `Option<Ordering>`.
  pub fn partial_cmp(&self, other: &TypeId) -> Option<Ordering> { unimplemented!() }

  /// Given a TypeId that represents a pointer returns whether that pointer is mutable. When called on anything else this returns false.
  pub fn points_mutably(self) -> bool { unimplemented!() }

  /// Given a TypeId that represents a pointer this returns the TypeId which that pointer points to. When called on anything else this returns None.
  pub fn points_to(self) -> Option<TypeId> { unimplemented!() }

  /// Returns the size of the type represented by this TypeId. None if it is unsized.
  pub fn size(self) -> Option<usize> { unimplemented!() }

  /// Use `std::any::TypeId::to_owned(&self)` to obtain `T`.
  pub fn to_owned(&self) -> T { unimplemented!() }

  /// Checks if the TypeId implements the trait. If it does it returns TraitImpl which can be used to build a fat pointer. It can only be called at compile time. self must be the TypeId of a sized type or None will be returned.
  pub fn trait_info_of(self) -> Option<TraitImpl<T>>where T: TryAsDynCompatible<'a> + ?Sized, { unimplemented!() }

  /// Checks if the TypeId implements the trait of trait_represented_by_type_id. If it does it returns TraitImpl which can be used to build a fat pointer. It can only be called at compile time. self must be the TypeId of a sized type or None will be returned.
  pub fn trait_info_of_trait_type_id( self, trait_represented_by_type_id: TypeId, ) -> Option<TraitImpl<*const ()>> { unimplemented!() }

  /// Use `std::any::TypeId::try_from(value: U)` to obtain `Result<T, !>`.
  pub fn try_from(value: U) -> Result<T, !> { unimplemented!() }

  /// Use `std::any::TypeId::try_into(self)` to obtain `Result<U, <U as TryFrom<T>>::Error>`.
  pub fn try_into(self) -> Result<U, <U as TryFrom<T>>::Error> { unimplemented!() }

  /// Use `std::any::TypeId::type_id(&self)` to obtain `TypeId`.
  pub fn type_id(&self) -> TypeId { unimplemented!() }

  /// Returns the variant representing type at the given index of the type represented by this TypeId. Use it to get the name of an enum variant or check whether it is non_exhaustive.
  pub fn variant(self, variant_index: usize) -> VariantId { unimplemented!() }

  /// Returns the number of variants of the type represented by this TypeId.
  pub fn variants(self) -> usize { unimplemented!() }

}
