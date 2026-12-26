# `blood test` works on a package. A `package.blood`
# with only a name is enough.
$ echo 'Package { name: "pages" }' > package.blood

# Tape-driven tests run on the VM. Use `--engine vm`
# so `pick` can draw and shrink.
$ blood test --engine vm
query-v2 test scope=workspace
pages.all rows fit (depth 0, Direct) vm
  pass cases=8
ok listed=0 picked=2 executed=2 passed=2 failed=0 skipped=0 ...
