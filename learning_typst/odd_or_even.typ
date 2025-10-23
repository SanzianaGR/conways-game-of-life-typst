#let odd_or_even(n) = {
    if (calc.rem(n, 2) == 0) {
        "even"
    }
    else {
        "odd"
    }
}

1 is #odd_or_even(1)

2 is #odd_or_even(2)
