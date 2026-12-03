program collatz_csv
    use, intrinsic :: iso_fortran_env, only: int64
    implicit none

    integer(int64) :: n, current
    integer :: step, unit_num

    n = 27_int64
    current = n
    step = 0

    open(newunit=unit_num, file="collatz_data.csv", status="replace", action="write")
    write(unit_num, '(A)') "step,value"
    write(unit_num, '(I0, A, I0)') step, ",", current

    do while (current /= 1_int64)
        if (mod(current, 2_int64) == 0_int64) then
            current = current / 2_int64
        else
            current = 3_int64 * current + 1_int64
        end if
        step = step + 1
        write(unit_num, '(I0, A, I0)') step, ",", current
    end do

    close(unit_num)
    print *, "Data written to collatz_data.csv"
end program collatz_csv
