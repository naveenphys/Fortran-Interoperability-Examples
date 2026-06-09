      MODULE mod_f_utils

      PRIVATE
      PUBLIC :: multiply

      CONTAINS

      SUBROUTINE multiply(a, a0, n) BIND(C)
      USE, INTRINSIC :: ISO_C_BINDING
      REAL(C_DOUBLE), INTENT(INOUT) :: a(*)
      REAL(C_DOUBLE), VALUE :: a0
      INTEGER(C_INT), VALUE :: n
      INTEGER :: i

      DO i = 1, n
        a(i) = a0 * a(i)
      END DO

      END SUBROUTINE multiply

      END MODULE mod_f_utils
