# `blood test` works on a package. A `package.blood`
# with only a name is enough.
$ echo 'Package { name: "testing" }' > package.blood

# `blood test` runs every `test` block.
$ blood test
ok listed=0 picked=3 executed=3 passed=3 failed=0 skipped=0 ...

# `--tag` keeps tests with that tag; the slow case is
# cached from the full run.
$ blood test --tag slow
ok listed=0 picked=1 executed=0 passed=1 failed=0 skipped=0 ...

# The file is still a program.
$ blood run testing.blood
hello, world
