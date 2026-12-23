return {
  ["operators"] = { "%" },
  ["version"] = 1,
  ["language"] = "Fortran",
  ["files"] = { "%.inc$", "%.f$", "%.f90$", "%.f95$" },
  ["words"] = {
    ["keyword"] = "allocatable call character complex concurrent contains cycle do else end extends function if implicit integer logical module only parameter print private program protected public real result sequence stop struct subroutine then type use write",
    ["type"] = ".and. .eq. .eqv. .false. .ge .gt. .le. .lt. .ne. .neqv. .not. .or. .true. len none",
  },
}
