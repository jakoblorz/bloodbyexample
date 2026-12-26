# Program flags go after `--`. `-n` / `--count` sets the
# repeat; names are positional. Default count is 1.
$ blood run command-line-flags.blood -- -n 2 ana bob
hello, ana
hello, ana
hello, bob
hello, bob

$ blood run command-line-flags.blood -- ana
hello, ana

# `--help` prints usage and defaults.
$ blood run command-line-flags.blood -- --help
Greet each name a given number of times.

Usage: greet [OPTIONS] [NAMES]...

Arguments:
  [NAMES]...  Who to greet

Options:
  -n, --count <COUNT>  How many times to greet [default: 1]
  -h, --help           Print help
