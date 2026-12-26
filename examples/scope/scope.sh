# Joining in source order prints 1, 2, 3. With
# `PoolTasks`, tasks run concurrently; only the print
# order is ours.
$ blood run scope.blood
Worker 1 done
Worker 2 done
Worker 3 done
