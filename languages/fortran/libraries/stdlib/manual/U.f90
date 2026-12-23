!> Returns the upper bounds of an array, or a single upper bound along the DIM dimension.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind. If DIM is absent, the result is an array of the upper bounds of ARRAY. If DIM is present, the result is a scalar corresponding to the upper bound of the array along that dimension. If ARRAY is an expression rather than a whole array or array structure component, or if it has a zero extent along the relevant dimension, the upper bound is taken to be the number of elements along the relevant dimension.
!> Fortran 90 and later, with KIND argument Fortran 2003 and later
intrinsic function UBOUND(ARRAY [, DIM [, KIND]])
end function

!> Returns the upper cobounds of a coarray, or a single upper cobound along the DIM codimension.
!> The return value is of type INTEGER and of kind KIND. If KIND is absent, the return value is of default integer kind. If DIM is absent, the result is an array of the lower cobounds of COARRAY. If DIM is present, the result is a scalar corresponding to the lower cobound of the array along that codimension.
!> Fortran 2008 and later
intrinsic function UCOBOUND(COARRAY [, DIM [, KIND]])
end function

!> Convert to unsigned type
!> Extension.
intrinsic function UINT(A [, KIND)
end function

!> Sets the file creation mask to MASK. If called as a function, it returns the old value. If called as a subroutine and argument OLD if it is supplied, it is set to the old value. See umask(2).
!> GNU extension
subroutine UMASK(MASK [, OLD])
end subroutine

!> UMASKL(I[, KIND]) has its leftmost I bits set to 1, and the remaining bits set to 0.
!> The return value is of type UNSIGNED. If KIND is present, it specifies the kind value of the return type; otherwise, it is of the default unsigned kind.
!> Extension (see Unsigned integers)
intrinsic function UMASKL(I[, KIND])
end function

!> UMASKL(I[, KIND]) has its rightmost I bits set to 1, and the remaining bits set to 0.
!> The return value is of type UNSIGNED. If KIND is present, it specifies the kind value of the return type; otherwise, it is of the default integer kind.
!> Extension (see Unsigned integers)
intrinsic function UMASKR(I[, KIND])
end function

!> Unlinks the file PATH. A null character (CHAR(0)) can be used to mark the end of the name in PATH; otherwise, trailing blanks in the file name are ignored. If the STATUS argument is supplied, it contains 0 on success or a nonzero error code upon return; see unlink(2). This intrinsic is provided in both subroutine and function forms; however, only one form can be used in any given program unit.
!> GNU extension
subroutine UNLINK(PATH [, STATUS])
end subroutine

!> Store the elements of VECTOR in an array of higher rank.
!> The resulting array corresponds to FIELD with TRUE elements of MASK replaced by values from VECTOR in array element order.
!> Fortran 90 and later
intrinsic function UNPACK(VECTOR, MASK, FIELD)
end function
