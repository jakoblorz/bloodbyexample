# Pipe a lowercase line in.
$ echo 'hello' | blood run line-filters.blood
HELLO

# Multiple lines work too.
$ printf 'hello\nfilter\n' | blood run line-filters.blood
HELLO
FILTER
