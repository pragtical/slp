import std.traits;

/// Params: T = The type to qualify Returns: `T` with the `inout` qualifier added.
alias InoutOf(T);

/// Params: T = The type to qualify Returns: `T` with the `const` qualifier added.
alias ConstOf(T);

/// Params: T = The type to qualify Returns: `T` with the `shared` qualifier added.
alias SharedOf(T);

/// Params: T = The type to qualify Returns: `T` with the `inout` and `shared` qualifiers added.
alias SharedInoutOf(T);

/// Params: T = The type to qualify Returns: `T` with the `const` and `shared` qualifiers added.
alias SharedConstOf(T);

/// Params: T = The type to qualify Returns: `T` with the `const`, `shared`, and `inout` qualifiers added.
alias SharedConstInoutOf(T);

/// Params: T = The type to qualify Returns: `T` with the `immutable` qualifier added.
alias ImmutableOf(T);
/// Get a $(D_PARAM AliasSeq) of $(I all) base classes of $(D_PARAM T), in decreasing order, followed by $(D_PARAM T)'s interfaces. $(D_PARAM TransitiveBaseTypeTuple!Object) yields the empty type tuple.
alias TransitiveBaseTypeTuple(T);

/// Returns an alias to the template that `T` is an instance of. It will return `void` if a symbol without a template is given.
alias TemplateOf(alias T : Base!Args, alias Base, Args...);

/// Returns an alias to the template that `T` is an instance of. It will return `void` if a symbol without a template is given.
alias TemplateOf(alias T);

/// Returns a `AliasSeq` of the template arguments used to instantiate `T`.
alias TemplateArgsOf(alias T : Base!Args, alias Base, Args...);

/// Returns a `AliasSeq` of the template arguments used to instantiate `T`.
alias TemplateArgsOf(T : Base!Args, alias Base, Args...);

/// Returns the target type of a pointer.
alias PointerTarget(T : T*);

/// Get the Key type of an Associative Array.
alias KeyType(V : V[K], K);

/// Get the Value type of an Associative Array.
alias ValueType(V : V[K], K);

/// Select one of two functions to run via template parameter.
A select(bool cond : true, A, B)(A a, lazy B b);

/// Select one of two functions to run via template parameter.
B select(bool cond : false, A, B)(lazy A a, B b);
