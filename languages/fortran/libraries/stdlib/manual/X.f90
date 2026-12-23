!> Bitwise logical exclusive or. This intrinsic routine is provided for backwards compatibility with GNU Fortran 77. For integer arguments, programmers should consider the use of the IEOR — Bitwise logical exclusive or intrinsic and for logical arguments the .NEQV. operator, which are both defined by the Fortran standard.
!> The return type is either a scalar INTEGER or a scalar LOGICAL. If the kind type parameters differ, then the smaller kind type is implicitly converted to larger kind, and the return has the larger kind. A boz-literal-constant is converted to an INTEGER with the kind type parameter of the other argument as-if a call to INT — Convert to integer type occurred.
!> GNU extension
intrinsic function XOR(I, J)
end function
