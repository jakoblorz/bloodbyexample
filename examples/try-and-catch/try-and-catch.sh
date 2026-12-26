$ blood run try-and-catch.blood
100
200
app: TooBig { n: 200 }

# The catch block returns `1`, so the process exits 1.
$ echo $?
1
