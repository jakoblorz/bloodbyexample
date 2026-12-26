# With `FOO` unset, the program prints a stable
# message instead of an empty value.
$ blood run environment-variables.blood
FOO not set
BAR: not set

# A value in the environment is picked up at run
# time.
$ FOO=1 blood run environment-variables.blood
FOO: 1
BAR: not set

$ FOO=1 BAR=2 blood run environment-variables.blood
FOO: 1
BAR: 2
