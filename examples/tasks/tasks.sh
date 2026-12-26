# `Tasks.Deterministic` runs forks in source order, so
# the output is stable. `PoolTasks` runs on OS threads
# and may interleave prints.
$ blood run tasks.blood
direct : 0
direct : 1
direct : 2
task : 0
task : 1
task : 2
going
fork : 42
done
