# Note that derived `Show` prints `Pair { ... }`
# and `Status.Open`.
$ blood run derive.blood
true
Pair { left: 7, right: 3 }
Pair { left: 9, right: 3 }
false
Status.Open
Status.Paid { at: 3 }
