program collatz_tracer
    use, intrinsic :: iso_fortran_env, only: int64
    implicit none

    integer(int64) :: start_n

    start_n = 27_int64
    call trace_collatz(start_n)

contains

    subroutine trace_collatz(n)
        integer(int64), intent(in) :: n
        integer(int64) :: current, max_peak
        integer :: steps

        if (n <= 0_int64) then
            print *, "Please enter a positive integer."
            return
        end if

        current = n
        max_peak = n
        steps = 0

        write(*, '(A, I0)') "Starting number: ", n
        write(*, '(A)', advance='no') "Sequence: "
        write(*, '(I0)', advance='no') current

        do while (current /= 1_int64)
            if (mod(current, 2_int64) == 0_int64) then
                current = current / 2_int64
            else
                current = 3_int64 * current + 1_int64
            end if

            if (current > max_peak) then
                max_peak = current
            end if

            steps = steps + 1
            write(*, '(A, I0)', advance='no') " -> ", current
        end do

        print * ""
        write(*, '(A, I0)') "Total steps: ", steps
        write(*, '(A, I0)') "Peak value:  ", max_peak
    end subroutine trace_collatz

end program collatz_tracer
