import std.meta;

/// Creates a sequence of zero or more aliases. This is most commonly used as template parameters or arguments.
alias AliasSeq(TList...);

/// Allows `alias`ing of any single symbol, type or compile-time expression.
alias Alias(alias a);

/// Instantiates the given template with the given parameters.
alias Instantiate(alias Template, Params...);
