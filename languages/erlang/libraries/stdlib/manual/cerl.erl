-doc """
Erlang/OTP compiler module. Call its exports as `cerl:Function(Args)`.
""".
-module(cerl).

  -doc """
  Creates a syntax tree corresponding to an Erlang term.
  """.
  -spec abstract(Term :: term()) -> c_literal().

  -doc """
  Appends Annotations to the list of user annotations of Node.
  """.
  -spec add_ann(Annotations :: [term()], Node :: cerl()) -> cerl().

  -doc """
  Returns the pattern subtree of an abstract pattern alias.
  """.
  -spec alias_pat(Node :: c_alias()) -> cerl().

  -doc """
  Returns the variable subtree of an abstract pattern alias.
  """.
  -spec alias_var(Node :: c_alias()) -> c_var().

  -doc """
  See also: abstract/1.
  """.
  -spec ann_abstract(Annotations :: [term()], Term :: term()) -> c_literal().

  -doc """
  See also: c_alias/2.
  """.
  -spec ann_c_alias(Annotations :: [term()], Variable :: c_var(), Pattern :: cerl()) -> c_alias().

  -doc """
  See also: c_apply/2.
  """.
  -spec ann_c_apply(Annotations :: [term()], Operator :: cerl(), Arguments :: [cerl()]) -> c_apply().

  -doc """
  See also: c_atom/1.
  """.
  -spec ann_c_atom(Annotations :: [term()], Name :: atom() | string()) -> c_literal().

  -doc """
  See also: c_binary/1.
  """.
  -spec ann_c_binary(Annotations :: [term()], Segments :: [cerl()]) -> c_binary().

  -doc """
  Equivalent to ann_c_bitstr(As, Value, Size, abstract(1), Type, Flags).
  """.
  -spec ann_c_bitstr(Annotations :: [term()], Value :: cerl(), Size :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  See also: ann_c_bitstr/5, c_bitstr/5.
  """.
  -spec ann_c_bitstr(Annotations :: [term()], Value :: cerl(), Size :: cerl(), Unit :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  See also: c_call/3.
  """.
  -spec ann_c_call(Annotations :: [term()], Module :: cerl(), Name :: cerl(), Arguments :: [cerl()]) -> c_call().

  -doc """
  See also: c_case/2.
  """.
  -spec ann_c_case(Annotations :: [term()], Argument :: cerl(), Clauses :: [cerl()]) -> c_case().

  -doc """
  See also: c_catch/1.
  """.
  -spec ann_c_catch(Annotations :: [term()], Body :: cerl()) -> c_catch().

  -doc """
  See also: c_char/1.
  """.
  -spec ann_c_char(Annotations :: [term()], Value :: char()) -> c_literal().

  -doc """
  Equivalent to ann_c_clause(As, Patterns, c_atom(true), Body).
  """.
  -spec ann_c_clause(Annotations :: [term()], Patterns :: [cerl()], Body :: cerl()) -> c_clause().

  -doc """
  See also: ann_c_clause/3, c_clause/3.
  """.
  -spec ann_c_clause(Annotations :: [term()], Patterns :: [cerl()], Guard :: cerl(), Body :: cerl()) -> c_clause().

  -doc """
  See also: c_cons/2.
  """.
  -spec ann_c_cons(Annotations :: [term()], Head :: cerl(), Tail :: cerl()) -> c_literal() | c_cons().

  -doc """
  See also: c_cons_skel/2.
  """.
  -spec ann_c_cons_skel(Annotations :: [term()], Head :: cerl(), Tail :: cerl()) -> c_cons().

  -doc """
  See also: c_float/1.
  """.
  -spec ann_c_float(Annotations :: [term()], Value :: float()) -> c_literal().

  -doc """
  Equivalent to ann_c_var(As, {Atom, Arity}).
  """.
  -spec ann_c_fname(Annotations :: [term()], Name :: atom(), Arity :: arity()) -> c_var().

  -doc """
  See also: c_fun/2.
  """.
  -spec ann_c_fun(Annotations :: [term()], Variables :: [cerl()], Body :: cerl()) -> c_fun().

  -doc """
  See also: c_int/1.
  """.
  -spec ann_c_int(Annotations :: [term()], Value :: integer()) -> c_literal().

  -doc """
  See also: c_let/3.
  """.
  -spec ann_c_let(Annotations :: [term()], Variables :: [cerl()], Argument :: cerl(), Body :: cerl()) -> c_let().

  -doc """
  See also: c_letrec/2.
  """.
  -spec ann_c_letrec(Annotations :: [term()], Definitions :: [{cerl(), cerl()}], Body :: cerl()) -> c_letrec().

  -doc """
  See also: c_map/1.
  """.
  -spec ann_c_map(Annotations :: [term()], Pairs :: [c_map_pair()]) -> c_map() | c_literal().

  -doc """
  See also: c_map/2
  """.
  -spec ann_c_map(Annotations :: [term()], Argument :: c_map() | c_literal(), Pairs :: [c_map_pair()]) -> c_map() | c_literal().

  -doc """
  See also: c_map_pair/2, c_map_pair_exact/2.
  """.
  -spec ann_c_map_pair(Annotations :: [term()], Operation :: cerl(), Key :: cerl(), Value :: cerl()) -> c_map_pair().

  -doc """
  See also: c_map_pattern/2
  """.
  -spec ann_c_map_pattern(Annotations :: [term()], Pairs :: [c_map_pair()]) -> c_map().

  -doc """
  See also: ann_c_module/5, c_module/3.
  """.
  -spec ann_c_module(Annotations :: [term()], Name :: cerl(), Exports :: [cerl()], Definitions :: [{cerl(), cerl()}]) -> c_module().

  -doc """
  See also: ann_c_module/4, c_module/4.
  """.
  -spec ann_c_module(Annotations :: [term()], Name :: cerl(), Exports :: [cerl()], Attributes :: [{cerl(), cerl()}], Definitions :: [{cerl(), cerl()}]) -> c_module().

  -doc """
  See also: c_nil/0.
  """.
  -spec ann_c_nil(Annotations :: [term()]) -> c_literal().

  -doc """
  See also: c_primop/2.
  """.
  -spec ann_c_primop(Annotations :: [term()], Name :: cerl(), Arguments :: [cerl()]) -> c_primop().

  -doc """
  Equivalent to ann_c_receive(As, Clauses, c_atom(infinity), c_atom(true)).
  """.
  -spec ann_c_receive(Annotations :: [term()], Clauses :: [cerl()]) -> c_receive().

  -doc """
  See also: ann_c_receive/2, c_receive/3.
  """.
  -spec ann_c_receive(Annotations :: [term()], Clauses :: [cerl()], Timeout :: cerl(), Actions :: cerl()) -> c_receive().

  -doc """
  See also: c_record/2.
  """.
  -spec ann_c_record(Annotations :: [term()], Argument :: c_var() | c_record() | c_literal(), Id :: term(), Pairs :: [c_record_pair()]) -> #c_record{anno :: list(), arg :: cerl:c_var() | cerl:c_literal(), id :: cerl:c_literal(), es :: [cerl:c_record_pair()]}.

  -doc """
  See also: c_record/2.
  """.
  -spec ann_c_record_pair(Annotations :: [term()], Key :: cerl(), Value :: cerl()) -> c_record_pair().

  -doc """
  See also: c_seq/2.
  """.
  -spec ann_c_seq(Annotations :: [term()], Argument :: cerl(), Body :: cerl()) -> c_seq().

  -doc """
  See also: c_string/1.
  """.
  -spec ann_c_string(Annotations :: [term()], Value :: string()) -> c_literal().

  -doc """
  See also: c_try/5.
  """.
  -spec ann_c_try(Annotations :: [term()], Argument :: cerl(), Variables :: [cerl()], Body :: cerl(), ExceptionVars :: [cerl()], Handler :: cerl()) -> c_try().

  -doc """
  See also: c_tuple/1.
  """.
  -spec ann_c_tuple(Annotations :: [term()], Elements :: [cerl()]) -> c_tuple() | c_literal().

  -doc """
  See also: c_tuple_skel/1.
  """.
  -spec ann_c_tuple_skel(Annotations :: [term()], Elements :: [cerl()]) -> c_tuple().

  -doc """
  See also: c_values/1.
  """.
  -spec ann_c_values(Annotations :: [term()], Values :: [cerl()]) -> c_values().

  -doc """
  See also: c_var/1.
  """.
  -spec ann_c_var(Annotations :: [term()], Name :: var_name()) -> c_var().

  -doc """
  See also: make_data/2.
  """.
  -spec ann_make_data(Annotations :: [term()], Type :: dtype(), Elementes :: [cerl()]) -> c_lct().

  -doc """
  See also: make_data_skel/2.
  """.
  -spec ann_make_data_skel(Annotations :: [term()], Type :: dtype(), Elements :: [cerl()]) -> c_lct().

  -doc """
  Equivalent to ann_make_list(As, List, none).
  """.
  -spec ann_make_list(Annotations :: [term()], List :: [cerl()]) -> cerl().

  -doc """
  See also: ann_make_list/2, make_list/2.
  """.
  -spec ann_make_list(Annotations :: [term()], List :: [cerl()], Tail :: cerl() | none) -> cerl().

  -doc """
  Creates a syntax tree with the given annotations, type and subtrees.
  """.
  -spec ann_make_tree(Annotations :: [term()], Type :: ctype(), Groups :: [[cerl()], ...]) -> cerl().

  -doc """
  Returns the list of argument subtrees of an abstract function application.
  """.
  -spec apply_args(Node :: c_apply()) -> [cerl()].

  -doc """
  Returns the number of argument subtrees of an abstract function application.
  """.
  -spec apply_arity(Node :: c_apply()) -> arity().

  -doc """
  Returns the operator subtree of an abstract function application.
  """.
  -spec apply_op(Node :: c_apply()) -> cerl().

  -doc """
  Returns the literal string represented by an abstract atom. This always includes surrounding single-quote characters.
  """.
  -spec atom_lit(Node :: cerl()) -> nonempty_string().

  -doc """
  Returns the printname of an abstract atom.
  """.
  -spec atom_name(Node :: c_literal()) -> string().

  -doc """
  Returns the value represented by an abstract atom.
  """.
  -spec atom_val(Node :: c_literal()) -> atom().

  -doc """
  Returns the list of segment subtrees of an abstract binary-template.
  """.
  -spec binary_segments(Node :: c_binary()) -> [cerl()].

  -doc """
  Returns the total size in bits of an abstract bit-string template.
  """.
  -spec bitstr_bitsize(Node :: c_bitstr()) -> all | any | utf | non_neg_integer().

  -doc """
  Returns the flags subtree of an abstract bit-string template.
  """.
  -spec bitstr_flags(Node :: c_bitstr()) -> cerl().

  -doc """
  Returns the size subtree of an abstract bit-string template.
  """.
  -spec bitstr_size(Node :: c_bitstr()) -> cerl().

  -doc """
  Returns the type subtree of an abstract bit-string template.
  """.
  -spec bitstr_type(Node :: c_bitstr()) -> cerl().

  -doc """
  Returns the unit subtree of an abstract bit-string template.
  """.
  -spec bitstr_unit(Node :: c_bitstr()) -> cerl().

  -doc """
  Returns the value subtree of an abstract bit-string template.
  """.
  -spec bitstr_val(Node :: c_bitstr()) -> cerl().

  -doc """
  Creates an abstract pattern alias.
  """.
  -spec c_alias(Variable :: c_var(), Pattern :: cerl()) -> c_alias().

  -doc """
  Creates an abstract function application.
  """.
  -spec c_apply(Operator :: cerl(), Arguments :: [cerl()]) -> c_apply().

  -doc """
  Creates an abstract atom literal.
  """.
  -spec c_atom(Name :: atom() | string()) -> c_literal().

  -doc """
  Creates an abstract binary-template.
  """.
  -spec c_binary(Segments :: [cerl()]) -> c_binary().

  -doc """
  Equivalent to c_bitstr(Value, abstract(all), abstract(1), Type, Flags).
  """.
  -spec c_bitstr(Value :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  Equivalent to c_bitstr(Value, Size, abstract(1), Type, Flags).
  """.
  -spec c_bitstr(Value :: cerl(), Size :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  Creates an abstract bit-string template.
  """.
  -spec c_bitstr(Value :: cerl(), Size :: cerl(), Unit :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  Creates an abstract inter-module call.
  """.
  -spec c_call(Module :: cerl(), Name :: cerl(), Arguments :: [cerl()]) -> c_call().

  -doc """
  Creates an abstract case-expression.
  """.
  -spec c_case(Argument :: cerl(), Clauses :: [cerl()]) -> c_case().

  -doc """
  Creates an abstract catch-expression.
  """.
  -spec c_catch(Body :: cerl()) -> c_catch().

  -doc """
  Creates an abstract character literal.
  """.
  -spec c_char(Value :: non_neg_integer()) -> c_literal().

  -doc """
  Equivalent to c_clause(Patterns, c_atom(true), Body).
  """.
  -spec c_clause(Patterns :: [cerl()], Body :: cerl()) -> c_clause().

  -doc """
  Creates an an abstract clause.
  """.
  -spec c_clause(Patterns :: [cerl()], Guard :: cerl(), Body :: cerl()) -> c_clause().

  -doc """
  Creates an abstract list constructor.
  """.
  -spec c_cons(Head :: cerl(), Tail :: cerl()) -> c_literal() | c_cons().

  -doc """
  Creates an abstract list constructor skeleton.
  """.
  -spec c_cons_skel(Head :: cerl(), Tail :: cerl()) -> c_cons().

  -doc """
  Creates an abstract floating-point literal.
  """.
  -spec c_float(Value :: float()) -> c_literal().

  -doc """
  Equivalent to c_var({Name, Arity}).
  """.
  -spec c_fname(Name :: atom(), Arity :: arity()) -> c_var().

  -doc """
  Creates an abstract fun-expression.
  """.
  -spec c_fun(Variables :: [cerl()], Body :: cerl()) -> c_fun().

  -doc """
  Creates an abstract integer literal.
  """.
  -spec c_int(Value :: integer()) -> c_literal().

  -doc """
  Creates an abstract let-expression.
  """.
  -spec c_let(Variables :: [cerl()], Argument :: cerl(), Body :: cerl()) -> c_let().

  -doc """
  Creates an abstract letrec-expression.
  """.
  -spec c_letrec(Definitions :: [{cerl(), cerl()}], Body :: cerl()) -> c_letrec().

  -doc """
  Creates an abstract map constructor.
  """.
  -spec c_map(Pairs :: [c_map_pair()]) -> c_map().

  -doc """
  Creates an abstract map update expression.
  """.
  -spec c_map(Argument :: cerl(), Pairs :: [c_map_pair()]) -> c_map().

  -doc """
  Creates an abstract map pair using the assoc operator.
  """.
  -spec c_map_pair(Key :: cerl(), Value :: cerl()) -> c_map_pair().

  -doc """
  Creates an abstract map pair using the exact operator.
  """.
  -spec c_map_pair_exact(Key :: cerl(), Value :: cerl()) -> c_map_pair().

  -doc """
  Creates an abstract map pattern.
  """.
  -spec c_map_pattern(Pairs :: [c_map_pair()]) -> c_map().

  -doc """
  Equivalent to c_module(Name, Exports, [], Definitions).
  """.
  -spec c_module(Name :: cerl(), Exports :: [cerl()], Definitions :: [{cerl(), cerl()}]) -> c_module().

  -doc """
  Creates an abstract module definition.
  """.
  -spec c_module(Name :: cerl(), Exports :: [cerl()], Attributes :: [{cerl(), cerl()}], Definitions :: [{cerl(), cerl()}]) -> c_module().

  -doc """
  Creates an abstract empty list.
  """.
  -spec c_nil() -> c_literal().

  -doc """
  Creates an abstract primitive operation call.
  """.
  -spec c_primop(Name :: cerl(), Arguments :: [cerl()]) -> c_primop().

  -doc """
  Equivalent to c_receive(Clauses, c_atom(infinity), c_atom(true)).
  """.
  -spec c_receive(Clauses :: [cerl()]) -> c_receive().

  -doc """
  Creates an abstract receive-expression.
  """.
  -spec c_receive(Clauses :: [cerl()], Timeout :: cerl(), Action :: cerl()) -> c_receive().

  -doc """
  Creates an abstract record constructor.
  """.
  -spec c_record(Argument :: record_id(), Pairs :: [c_record_pair()]) -> #c_record{anno :: list(), arg :: cerl:c_var() | cerl:c_literal(), id :: cerl:c_literal(), es :: [cerl:c_record_pair()]}.

  -doc """
  Creates an abstract record pair.
  """.
  -spec c_record_pair(Key :: c_literal(), Value :: cerl()) -> c_record_pair().

  -doc """
  Creates an abstract sequencing expression.
  """.
  -spec c_seq(Argument :: cerl(), Body :: cerl()) -> c_seq().

  -doc """
  Creates an abstract string literal.
  """.
  -spec c_string(Value :: string()) -> c_literal().

  -doc """
  Creates an abstract try-expression.
  """.
  -spec c_try(Argument :: cerl(), Variables :: [cerl()], Body :: cerl(), ExceptionVars :: [cerl()], Handler :: cerl()) -> c_try().

  -doc """
  Creates an abstract tuple.
  """.
  -spec c_tuple(Elements :: [cerl()]) -> c_tuple() | c_literal().

  -doc """
  Creates an abstract tuple skeleton.
  """.
  -spec c_tuple_skel(Elements :: [cerl()]) -> c_tuple().

  -doc """
  Creates an abstract value list.
  """.
  -spec c_values(Elements :: [cerl()]) -> c_values().

  -doc """
  Creates an abstract variable.
  """.
  -spec c_var(Name :: var_name()) -> c_var().

  -doc """
  Returns the list of argument subtrees of an abstract inter-module call.
  """.
  -spec call_args(Node :: c_call()) -> [cerl()].

  -doc """
  Returns the number of argument subtrees of an abstract inter-module call.
  """.
  -spec call_arity(Node :: c_call()) -> arity().

  -doc """
  Returns the module subtree of an abstract inter-module call.
  """.
  -spec call_module(Node :: c_call()) -> cerl().

  -doc """
  Returns the name subtree of an abstract inter-module call.
  """.
  -spec call_name(Node :: c_call()) -> cerl().

  -doc """
  Returns the argument subtree of an abstract case-expression.
  """.
  -spec case_arg(Node :: c_case()) -> cerl().

  -doc """
  Equivalent to clause_arity(hd(case_clauses(Node))), but potentially more efficient.
  """.
  -spec case_arity(Node :: c_case()) -> non_neg_integer().

  -doc """
  Returns the list of clause subtrees of an abstract case-expression.
  """.
  -spec case_clauses(Node :: c_case()) -> [cerl()].

  -doc """
  Returns the body subtree of an abstract catch-expression.
  """.
  -spec catch_body(Node :: c_catch()) -> cerl().

  -doc """
  Returns the literal string represented by an abstract character. This includes a leading $ character.
  """.
  -spec char_lit(Node :: c_literal()) -> nonempty_string().

  -doc """
  Returns the value represented by an abstract character literal.
  """.
  -spec char_val(Node :: c_literal()) -> char().

  -doc """
  Returns the number of pattern subtrees of an abstract clause.
  """.
  -spec clause_arity(Node :: c_clause()) -> non_neg_integer().

  -doc """
  Returns the body subtree of an abstract clause.
  """.
  -spec clause_body(Node :: c_clause()) -> cerl().

  -doc """
  Returns the guard subtree of an abstract clause.
  """.
  -spec clause_guard(Node :: c_clause()) -> cerl().

  -doc """
  Returns the list of pattern subtrees of an abstract clause.
  """.
  -spec clause_pats(Node :: c_clause()) -> [cerl()].

  -doc """
  Returns the list of all abstract variables in the patterns of an abstract clause.
  """.
  -spec clause_vars(Node :: c_clause()) -> [cerl()].

  -doc """
  Returns the Erlang term represented by a syntax tree.
  """.
  -spec concrete(Node :: c_literal()) -> term().

  -doc """
  Returns the head subtree of an abstract list constructor.
  """.
  -spec cons_hd(Node :: c_cons() | c_literal()) -> cerl().

  -doc """
  Returns the tail subtree of an abstract list constructor.
  """.
  -spec cons_tl(Node :: c_cons() | c_literal()) -> cerl().

  -doc """
  Copies the list of user annotations from Source to Target.
  """.
  -spec copy_ann(Source :: cerl(), Target :: cerl()) -> cerl().

  -doc """
  Returns the number of subtrees of a data constructor node.
  """.
  -spec data_arity(Node :: c_lct()) -> non_neg_integer().

  -doc """
  Returns the list of subtrees of a data constructor node.
  """.
  -spec data_es(Node :: c_lct()) -> [cerl()].

  -doc """
  Returns a type descriptor for a data constructor node. (Cf. is_data/1.)
  """.
  -spec data_type(Node :: c_lct()) -> dtype().

  -doc """
  Returns the numeral string represented by a floating-point literal node.
  """.
  -spec float_lit(Node :: c_literal()) -> string().

  -doc """
  Returns the value represented by a floating-point literal node.
  """.
  -spec float_val(Node :: c_literal()) -> float().

  -doc """
  Returns the arity part of an abstract function name variable.
  """.
  -spec fname_arity(Node :: c_var()) -> arity().

  -doc """
  Returns the identifier part of an abstract function name variable.
  """.
  -spec fname_id(Node :: c_var()) -> atom().

  -doc """
  Ensures that literals have a compact representation.
  """.
  -spec fold_literal(Node :: cerl()) -> cerl().

  -doc """
  Translates an explicit record representation to a corresponding abstract syntax tree.
  """.
  -spec from_records(Node :: cerl()) -> cerl().

  -doc """
  Returns the number of parameter subtrees of an abstract fun-expression.
  """.
  -spec fun_arity(Node :: c_fun()) -> arity().

  -doc """
  Returns the body subtree of an abstract fun-expression.
  """.
  -spec fun_body(Node :: c_fun()) -> cerl().

  -doc """
  Returns the list of parameter subtrees of an abstract fun-expression.
  """.
  -spec fun_vars(Node :: c_fun()) -> [cerl()].

  -doc """
  Returns the list of user annotations associated with a syntax tree node.
  """.
  -spec get_ann(Node :: cerl()) -> [term()].

  -doc """
  Returns the numeral string represented by an integer literal node.
  """.
  -spec int_lit(Node :: c_literal()) -> string().

  -doc """
  Returns the value represented by an integer literal node.
  """.
  -spec int_val(Node :: c_literal()) -> integer().

  -doc """
  Returns true if Node is an abstract pattern alias, otherwise false.
  """.
  -spec is_c_alias(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract function application, otherwise false.
  """.
  -spec is_c_apply(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents an atom literal, otherwise false.
  """.
  -spec is_c_atom(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract binary-template, otherwise false.
  """.
  -spec is_c_binary(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract bit-string template, otherwise false.
  """.
  -spec is_c_bitstr(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract inter-module call expression, otherwise false.
  """.
  -spec is_c_call(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract case-expression, otherwise false.
  """.
  -spec is_c_case(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract catch-expression, otherwise false.
  """.
  -spec is_c_catch(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node may represent a character literal, otherwise false.
  """.
  -spec is_c_char(Node :: c_literal()) -> boolean().

  -doc """
  Returns true if Node is an abstract clause, otherwise false.
  """.
  -spec is_c_clause(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract list constructor, otherwise false.
  """.
  -spec is_c_cons(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents a floating-point literal, otherwise false.
  """.
  -spec is_c_float(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract function name variable, otherwise false.
  """.
  -spec is_c_fname(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract fun-expression, otherwise false.
  """.
  -spec is_c_fun(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents an integer literal, otherwise false.
  """.
  -spec is_c_int(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract let-expression, otherwise false.
  """.
  -spec is_c_let(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract letrec-expression, otherwise false.
  """.
  -spec is_c_letrec(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents a proper list, otherwise false.
  """.
  -spec is_c_list(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is any kind of abstract map (for constructing, updating or matching), otherwise false.
  """.
  -spec is_c_map(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents an empty abstract map, otherwise false.
  """.
  -spec is_c_map_empty(Node :: c_map() | c_literal()) -> boolean().

  -doc """
  Returns true if Node is an abstract map pattern, otherwise false.
  """.
  -spec is_c_map_pattern(Node :: c_map()) -> boolean().

  -doc """
  Returns true if Node is an abstract module definition, otherwise false.
  """.
  -spec is_c_module(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract empty list, otherwise false.
  """.
  -spec is_c_nil(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract primitive operation call, otherwise false.
  """.
  -spec is_c_primop(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract receive-expression, otherwise false.
  """.
  -spec is_c_receive(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract record, otherwise false.
  """.
  -spec is_c_record(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract sequencing expression, otherwise false.
  """.
  -spec is_c_seq(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node may represent a string literal, otherwise false.
  """.
  -spec is_c_string(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract try-expression, otherwise false.
  """.
  -spec is_c_try(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract tuple, otherwise false.
  """.
  -spec is_c_tuple(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract value list, otherwise false.
  """.
  -spec is_c_values(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is an abstract variable, otherwise false.
  """.
  -spec is_c_var(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents a data constructor, otherwise false.
  """.
  -spec is_data(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node is a leaf node, otherwise false.
  """.
  -spec is_leaf(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node represents a literal term, otherwise false.
  """.
  -spec is_literal(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Term can be represented as a literal, otherwise false.
  """.
  -spec is_literal_term(Term :: term()) -> boolean().

  -doc """
  Returns true if Node may represent a "printing" character, otherwise false. (Cf. is_c_char/1.)
  """.
  -spec is_print_char(Node :: cerl()) -> boolean().

  -doc """
  Returns true if Node may represent a string literal containing only "printing" characters, otherwise false.
  """.
  -spec is_print_string(Node :: cerl()) -> boolean().

  -doc """
  Returns the argument subtree of an abstract let-expression.
  """.
  -spec let_arg(Node :: c_let()) -> cerl().

  -doc """
  Returns the number of left-hand side variables of an abstract let-expression.
  """.
  -spec let_arity(Node :: c_let()) -> non_neg_integer().

  -doc """
  Returns the body subtree of an abstract let-expression.
  """.
  -spec let_body(Node :: c_let()) -> cerl().

  -doc """
  Returns the list of left-hand side variables of an abstract let-expression.
  """.
  -spec let_vars(Node :: c_let()) -> [cerl()].

  -doc """
  Returns the body subtree of an abstract letrec-expression.
  """.
  -spec letrec_body(Node :: c_letrec()) -> cerl().

  -doc """
  Returns the list of definitions of an abstract letrec-expression.
  """.
  -spec letrec_defs(Node :: c_letrec()) -> [{cerl(), cerl()}].

  -doc """
  Returns the list of left-hand side function variable subtrees of a letrec-expression.
  """.
  -spec letrec_vars(Node :: c_letrec()) -> [cerl()].

  -doc """
  Returns the list of element subtrees of an abstract list.
  """.
  -spec list_elements(Node :: c_cons() | c_literal()) -> [cerl()].

  -doc """
  Returns the number of element subtrees of an abstract list.
  """.
  -spec list_length(Node :: c_cons() | c_literal()) -> non_neg_integer().

  -doc """
  Creates a data constructor node with the specified type and subtrees. (Cf. data_type/1.)
  """.
  -spec make_data(Type :: dtype(), Elements :: [cerl()]) -> c_lct().

  -doc """
  Like make_data/2, but analogous to c_tuple_skel/1 and c_cons_skel/2.
  """.
  -spec make_data_skel(Type :: dtype(), Elements :: [cerl()]) -> c_lct().

  -doc """
  Equivalent to make_list(List, none).
  """.
  -spec make_list(List :: [cerl()]) -> cerl().

  -doc """
  Creates an abstract list from the elements in List and the optional Tail.
  """.
  -spec make_list(List :: [cerl()], Tail :: cerl() | none) -> cerl().

  -doc """
  Creates a syntax tree with the given type and subtrees.
  """.
  -spec make_tree(Type :: ctype(), Groups :: [[cerl()], ...]) -> cerl().

  -doc """
  Returns the argument subtree of an abstract map.
  """.
  -spec map_arg(Node :: c_map() | c_literal()) -> c_map() | c_literal().

  -doc """
  Returns the list of map pair subtrees of an abstract map.
  """.
  -spec map_es(Node :: c_map() | c_literal()) -> [c_map_pair()].

  -doc """
  Returns the key subtree of an abstract map pair.
  """.
  -spec map_pair_key(Node :: c_map_pair()) -> cerl().

  -doc """
  Returns the operation subtree of an abstract map pair.
  """.
  -spec map_pair_op(Node :: c_map_pair()) -> map_op().

  -doc """
  Returns the value subtree of an abstract map pair.
  """.
  -spec map_pair_val(Node :: c_map_pair()) -> cerl().

  -doc """
  Creates a meta-representation of a syntax tree.
  """.
  -spec meta(Tree :: cerl()) -> cerl().

  -doc """
  Returns the list of pairs of attribute key/value subtrees of an abstract module definition.
  """.
  -spec module_attrs(Node :: c_module()) -> [{cerl(), cerl()}].

  -doc """
  Returns the list of function definitions of an abstract module definition.
  """.
  -spec module_defs(Node :: c_module()) -> [{cerl(), cerl()}].

  -doc """
  Returns the list of exports subtrees of an abstract module definition.
  """.
  -spec module_exports(Node :: c_module()) -> [cerl()].

  -doc """
  Returns the name subtree of an abstract module definition.
  """.
  -spec module_name(Node :: c_module()) -> cerl().

  -doc """
  Returns the list of left-hand side function variable subtrees of an abstract module definition.
  """.
  -spec module_vars(Node :: c_module()) -> [cerl()].

  -doc """
  Returns the list of all abstract variables in the given patterns.
  """.
  -spec pat_list_vars(Patterns :: [cerl()]) -> [cerl()].

  -doc """
  Returns the list of all abstract variables in a pattern.
  """.
  -spec pat_vars(Node :: cerl()) -> [cerl()].

  -doc """
  Returns the list of argument subtrees of an abstract primitive operation call.
  """.
  -spec primop_args(Node :: c_primop()) -> [cerl()].

  -doc """
  Returns the number of argument subtrees of an abstract primitive operation call.
  """.
  -spec primop_arity(Node :: c_primop()) -> arity().

  -doc """
  Returns the name subtree of an abstract primitive operation call.
  """.
  -spec primop_name(Node :: c_primop()) -> cerl().

  -doc """
  Returns the action subtree of an abstract receive-expression.
  """.
  -spec receive_action(Node :: c_receive()) -> cerl().

  -doc """
  Returns the list of clause subtrees of an abstract receive-expression.
  """.
  -spec receive_clauses(Node :: c_receive()) -> [cerl()].

  -doc """
  Returns the timeout subtree of an abstract receive-expression.
  """.
  -spec receive_timeout(Node :: c_receive()) -> cerl().

  -doc """
  Returns the argument subtree of an abstract record.
  """.
  -spec record_arg(Node :: c_record()) -> c_var() | c_literal().

  -doc """
  Returns the list of native record pair subtrees of an abstract record.
  """.
  -spec record_es(Node :: c_record()) -> [c_record_pair()].

  -doc """
  Returns the identifier of of an abstract record.
  """.
  -spec record_id(Node :: c_record()) -> record_id().

  -doc """
  Returns the key subtree of an abstract record pair.
  """.
  -spec record_pair_key(Node :: c_record_pair()) -> c_literal().

  -doc """
  Returns the value subtree of an abstract record pair.
  """.
  -spec record_pair_val(Node :: c_record_pair()) -> cerl().

  -doc """
  Returns the argument subtree of an abstract sequencing expression.
  """.
  -spec seq_arg(Node :: c_seq()) -> cerl().

  -doc """
  Returns the body subtree of an abstract sequencing expression.
  """.
  -spec seq_body(Node :: c_seq()) -> cerl().

  -doc """
  Sets the list of user annotations of Node to Annotations.
  """.
  -spec set_ann(Node :: cerl(), Annotations :: [term()]) -> cerl().

  -doc """
  Returns the literal string represented by an abstract string. This includes surrounding double-quote characters "...".
  """.
  -spec string_lit(Node :: c_literal()) -> nonempty_string().

  -doc """
  Returns the value represented by an abstract string literal.
  """.
  -spec string_val(Node :: c_literal()) -> string().

  -doc """
  Returns the grouped list of all subtrees of a node.
  """.
  -spec subtrees(Node :: cerl()) -> [[cerl()]].

  -doc """
  Translates an abstract syntax tree to a corresponding explicit record representation.
  """.
  -spec to_records(Node :: cerl()) -> cerl().

  -doc """
  Returns the expression subtree of an abstract try-expression.
  """.
  -spec try_arg(Node :: c_try()) -> cerl().

  -doc """
  Returns the success body subtree of an abstract try-expression.
  """.
  -spec try_body(Node :: c_try()) -> cerl().

  -doc """
  Returns the list of exception variable subtrees of an abstract try-expression.
  """.
  -spec try_evars(Node :: c_try()) -> [cerl()].

  -doc """
  Returns the exception body subtree of an abstract try-expression.
  """.
  -spec try_handler(Node :: c_try()) -> cerl().

  -doc """
  Returns the list of success variable subtrees of an abstract try-expression.
  """.
  -spec try_vars(Node :: c_try()) -> [cerl()].

  -doc """
  Returns the number of element subtrees of an abstract tuple.
  """.
  -spec tuple_arity(Node :: c_tuple() | c_literal()) -> non_neg_integer().

  -doc """
  Returns the list of element subtrees of an abstract tuple.
  """.
  -spec tuple_es(Node :: c_tuple() | c_literal()) -> [cerl()].

  -doc """
  Returns the type tag of Node.
  """.
  -spec type(Node :: cerl()) -> ctype().

  -doc """
  Ensures that literals have a fully expanded representation.
  """.
  -spec unfold_literal(Node :: cerl()) -> cerl().

  -doc """
  See also: c_alias/2.
  """.
  -spec update_c_alias(Node :: c_alias(), Variable :: cerl(), Pattern :: cerl()) -> c_alias().

  -doc """
  See also: c_apply/2.
  """.
  -spec update_c_apply(Node :: c_apply(), Operator :: cerl(), Arguments :: [cerl()]) -> c_apply().

  -doc """
  See also: c_binary/1.
  """.
  -spec update_c_binary(Node :: c_binary(), Segments :: [cerl()]) -> c_binary().

  -doc """
  Equivalent to update_c_bitstr(Node, Value, Size, abstract(1), Type, Flags).
  """.
  -spec update_c_bitstr(Node :: c_bitstr(), Value :: cerl(), Size :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  See also: c_bitstr/5, update_c_bitstr/5.
  """.
  -spec update_c_bitstr(Node :: c_bitstr(), Value :: cerl(), Size :: cerl(), Unit :: cerl(), Type :: cerl(), Flags :: cerl()) -> c_bitstr().

  -doc """
  See also: c_call/3.
  """.
  -spec update_c_call(Node :: cerl(), Module :: cerl(), Name :: cerl(), Arguments :: [cerl()]) -> c_call().

  -doc """
  See also: c_case/2.
  """.
  -spec update_c_case(Node :: c_case(), Argument :: cerl(), Clauses :: [cerl()]) -> c_case().

  -doc """
  See also: c_catch/1.
  """.
  -spec update_c_catch(Node :: c_catch(), Body :: cerl()) -> c_catch().

  -doc """
  See also: c_clause/3.
  """.
  -spec update_c_clause(Node :: c_clause(), Patterns :: [cerl()], Guard :: cerl(), Body :: cerl()) -> c_clause().

  -doc """
  See also: c_cons/2.
  """.
  -spec update_c_cons(Node :: c_literal() | c_cons(), Head :: cerl(), Tail :: cerl()) -> c_literal() | c_cons().

  -doc """
  See also: c_cons_skel/2.
  """.
  -spec update_c_cons_skel(Node :: c_cons() | c_literal(), Head :: cerl(), Tail :: cerl()) -> c_cons().

  -doc """
  Like update_c_fname/3, but takes the arity from Node.
  """.
  -spec update_c_fname(Node :: c_var(), Name :: atom()) -> c_var().

  -doc """
  Equivalent to update_c_var(Old, {Atom, Arity}).
  """.
  -spec update_c_fname(Node :: c_var(), Name :: atom(), Arity :: arity()) -> c_var().

  -doc """
  See also: c_fun/2.
  """.
  -spec update_c_fun(Node :: c_fun(), Variables :: [cerl()], Body :: cerl()) -> c_fun().

  -doc """
  See also: c_let/3.
  """.
  -spec update_c_let(Node :: c_let(), Variables :: [cerl()], Argument :: cerl(), Body :: cerl()) -> c_let().

  -doc """
  See also: c_letrec/2.
  """.
  -spec update_c_letrec(Node :: c_letrec(), Definitions :: [{cerl(), cerl()}], Body :: cerl()) -> c_letrec().

  -doc """
  See also: c_map/1, c_map_pattern/1.
  """.
  -spec update_c_map(Node :: c_map(), Map :: cerl(), Pairs :: [c_map_pair()]) -> c_map() | c_literal().

  -doc """
  See also: c_map_pair/2, c_map_pair_exact/2.
  """.
  -spec update_c_map_pair(Node :: c_map_pair(), Operation :: map_op(), Key :: cerl(), Value :: cerl()) -> c_map_pair().

  -doc """
  See also: c_module/4.
  """.
  -spec update_c_module(Node :: c_module(), Name :: cerl(), Exports :: [cerl()], Attributes :: [{cerl(), cerl()}], Definitions :: [{cerl(), cerl()}]) -> c_module().

  -doc """
  See also: c_primop/2.
  """.
  -spec update_c_primop(Node :: cerl(), Name :: cerl(), Arguments :: [cerl()]) -> c_primop().

  -doc """
  See also: c_receive/3.
  """.
  -spec update_c_receive(Node :: c_receive(), Clauses :: [cerl()], Timeout :: cerl(), Action :: cerl()) -> c_receive().

  -doc """
  See also: c_record/2.
  """.
  -spec update_c_record(Node :: c_record() | c_literal(), Arg :: c_var() | c_literal(), Id :: record_id(), Pairs :: [c_record_pair()]) -> c_record().

  -doc """
  See also: c_record_pair/2.
  """.
  -spec update_c_record_pair(Node :: c_record_pair(), Key :: c_literal(), Value :: cerl()) -> c_record_pair().

  -doc """
  See also: c_seq/2.
  """.
  -spec update_c_seq(Node :: c_seq(), Argument :: cerl(), Body :: cerl()) -> c_seq().

  -doc """
  See also: c_try/5.
  """.
  -spec update_c_try(Node :: c_try(), Argument :: cerl(), Variables :: [cerl()], Body :: cerl(), ExceptionVars :: [cerl()], Handler :: cerl()) -> c_try().

  -doc """
  See also: c_tuple/1.
  """.
  -spec update_c_tuple(Node :: c_tuple() | c_literal(), Elements :: [cerl()]) -> c_tuple() | c_literal().

  -doc """
  See also: c_tuple_skel/1.
  """.
  -spec update_c_tuple_skel(Node :: c_tuple(), Elements :: [cerl()]) -> c_tuple().

  -doc """
  See also: c_values/1.
  """.
  -spec update_c_values(Node :: c_values(), Elements :: [cerl()]) -> c_values().

  -doc """
  See also: c_var/1.
  """.
  -spec update_c_var(Node :: c_var(), Name :: var_name()) -> c_var().

  -doc """
  See also: make_data/2.
  """.
  -spec update_data(Node :: cerl(), Type :: dtype(), Elements :: [cerl()]) -> c_lct().

  -doc """
  See also: make_data_skel/2.
  """.
  -spec update_data_skel(Node :: cerl(), Type :: dtype(), Elements :: [cerl()]) -> c_lct().

  -doc """
  Equivalent to update_list(Old, List, none).
  """.
  -spec update_list(Node :: cerl(), List :: [cerl()]) -> cerl().

  -doc """
  See also: make_list/2, update_list/2.
  """.
  -spec update_list(Node :: cerl(), List :: [cerl()], Tail :: cerl() | none) -> cerl().

  -doc """
  Creates a syntax tree with the given subtrees, and the same type and annotations as the node Node.
  """.
  -spec update_tree(Node :: cerl(), Groups :: [[cerl()], ...]) -> cerl().

  -doc """
  Creates a syntax tree with the given type and subtrees, and the same annotations as the node Node.
  """.
  -spec update_tree(Node :: cerl(), Type :: ctype(), Groups :: [[cerl()], ...]) -> cerl().

  -doc """
  Returns the number of element subtrees of an abstract value list.
  """.
  -spec values_arity(Node :: c_values()) -> non_neg_integer().

  -doc """
  Returns the list of element subtrees of an abstract value list.
  """.
  -spec values_es(Node :: c_values()) -> [cerl()].

  -doc """
  Returns the name of an abstract variable.
  """.
  -spec var_name(Node :: c_var()) -> var_name().
