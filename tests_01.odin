/*
A tech number has an even number of digits. 
If we split the number into two halves from the middle, 
then the sum of the two halves will be a number whose 
square would be the original number. 

Your task is to create a function that checks if a given number is a tech number.

Example:
    isTech(2025) => true
*/

package test

import "core:fmt"
print :: fmt.println

main :: proc() {
    print(is_tech_number_01(2025))

    // OUTPUT:
    // true
}


// simple, 'first way I thought of' solution
// Average Time in Debug Build:      410 ns
// Average Time in Optimized Build:   64 ns
is_tech_number_00 :: proc(n: int) -> bool {
    num_as_string := str(n)
    
    // return early if length is not even
    if len(num_as_string) % 2 != 0 {
        return false
    }

    mid_idx := len(num_as_string) / 2

    first_half  := num_as_string[:mid_idx]
    second_half := num_as_string[mid_idx:]

    first_half_int  := int_cast(first_half)
    second_half_int := int_cast(second_half)

    total_squared := int_pow(first_half_int + second_half_int, 2)

    return total_squared == n
}


// better, more efficient solution
// doesn't allocate memory for string
// Average Time in Debug Build:      103 ns
// Average Time in Optimized Build:   21 ns
is_tech_number_01 :: proc(n: int) -> bool {
    if n < 10 {
        return false // single-digit numbers can't be Tech Numbers
    }

    // count digits using math instead of converting to string
    // and checking the length of the string
    num_digits := 0
    temp := n
    for (temp > 0) {  // while (temp > 0)...
        temp /= 10
        num_digits += 1
    }

    if num_digits % 2 != 0 {
        return false
    }

    // ---------------------------------------------------------
    // this is how to get the `first_half` and `second_half` using
    // math instead of string slicing
    half_digits := num_digits / 2
    divisor     := int_pow(10, half_digits)

    first_half  := n / divisor
    second_half := n % divisor
    // ---------------------------------------------------------

    total_squared := int_pow(first_half + second_half, 2)

    return total_squared == n
}
