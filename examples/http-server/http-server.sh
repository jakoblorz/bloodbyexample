# Set up the project as in [HTTP Client](http-client), then
# start the server in the background.
$ blood run &

# The memory layer starts empty.
$ curl localhost:8080/notes
[]

# Post a note, then read it back by id.
$ curl -d '{"text":"milk"}' localhost:8080/notes
{"id":1,"text":"milk"}
$ curl localhost:8080/notes/1
{"id":1,"text":"milk"}
