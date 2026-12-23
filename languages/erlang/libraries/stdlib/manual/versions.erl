-doc """
Erlang/OTP runtime_tools module. Call its exports as `versions:Function(Args)`.
""".
-module(versions).

  -doc """
  Calculates the branch identifier of the branch that the version V exists on.
  """.
  -spec branch(V :: vsn_string()) -> vsn_branch_string().

  -doc """
  Calculates the base version of the branch B.
  """.
  -spec branch_base(B :: vsn_branch_string()) -> vsn_string().

  -doc """
  Checks whether or not the version V is a valid version.
  """.
  -spec check(V :: vsn_string()) -> true | false.

  -doc """
  Compares the versions V1 and V2. The return value tells you how V1 compares to V2.
  """.
  -spec compare(V1 :: vsn_string(), V2 :: vsn_string()) -> same | ancestor | descendant | undefined.

  -doc """
  Checks whether or not the version VL is a valid version list representation.
  """.
  -spec list_check(VL :: vsn_list()) -> true | false.

  -doc """
  Compare two versions on the version list format.
  """.
  -spec list_compare(VL1 :: vsn_list(), VL2 :: vsn_list()) -> same | ancestor | descendant | undefined.

  -doc """
  Convert a version from the vsn_list/0 type to the vsn_string/0 type.
  """.
  -spec list_to_string(VL :: vsn_list()) -> vsn_string().

  -doc """
  Convert a version from the vsn_string/0 type to the vsn_list/0 type.
  """.
  -spec string_to_list(V :: vsn_string()) -> vsn_list().
