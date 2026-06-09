      PROGRAM main
      USE, INTRINSIC :: ISO_C_BINDING

      INTERFACE
        SUBROUTINE c_init(a, a0, n)
        USE, INTRINSIC :: ISO_C_BINDING
        BIND (C, NAME='c_init_')
!       Dimension(:,:) is not accepted by the C-interface.
!       Section 19.5
        REAL(C_DOUBLE), INTENT(INOUT) :: a(*)
        REAL(C_DOUBLE), VALUE :: a0
        INTEGER(C_INT), VALUE :: n
        END SUBROUTINE c_init
      END INTERFACE

      INTERFACE
        SUBROUTINE c_print(a, n)
        USE, INTRINSIC :: ISO_C_BINDING
        BIND (C, NAME='c_print_')
        REAL(C_DOUBLE), INTENT(IN) :: a(*)
        INTEGER(C_INT), VALUE :: n
        END SUBROUTINE c_print
      END INTERFACE

      INTEGER(C_INT), PARAMETER :: N = 64
      REAL(C_DOUBLE), PARAMETER :: X0 = 2.0
      REAL(C_DOUBLE), ALLOCATABLE, DIMENSION(:) :: x

      ALLOCATE(x(N))

      CALL c_init(x, X0, N)

      CALL c_print(x, N)

      DEALLOCATE(x)

      END PROGRAM MAIN
