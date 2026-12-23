// Use `interface SubobjectDestroy` from the implicit Core prelude.
interface SubobjectDestroy {

  // Implement the `SubobjectDestroy` operation for this type.
  fn Op(ref self);

}

// Use `interface DestroyImpl` from the implicit Core prelude.
interface DestroyImpl {

  // Implement the `DestroyImpl` operation for this type.
  fn Op(ref self);

}

// Use `constraint Destroy` from the implicit Core prelude.
constraint Destroy {

}

// Call `Core.SelfDestruct` for its side effects.
fn SelfDestruct[T: Destroy](ref t: T);

// Use `interface TrivialDestroyImpl` from the implicit Core prelude.
interface TrivialDestroyImpl {

}

// Use `constraint TrivialDestroy` from the implicit Core prelude.
constraint TrivialDestroy {

}
