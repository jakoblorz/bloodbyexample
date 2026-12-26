# We expect exactly 50,000 operations. A plain `n += 1`
# from several tasks would lose updates.
$ blood run atomic-counters.blood
ops: 50000
