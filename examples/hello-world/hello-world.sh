# To run the program, put the code in `hello-world.blood`
# and use `blood run`.
$ blood run hello-world.blood
hello world

# Sometimes you'll want a binary. `blood build` works
# on a package, so make one with this program as
# `main.blood`.
$ blood new hello
$ cp hello-world.blood hello/main.blood
$ cd hello
$ blood build -o hello-world

# Then run the binary directly.
$ ./hello-world
hello world
